"""Low-memory, resumable Lean driver. Produces no proofs outside Lean."""
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
from pathlib import Path
import argparse, hashlib, json, os, shutil, subprocess, sys, time

base=Path(__file__).resolve().parent
args=argparse.ArgumentParser()
args.add_argument('--lean',default='lean')
args.add_argument('--packages',type=Path,default=base/'.lake/packages')
args.add_argument('--build',type=Path,default=base/'.kernel')
args.add_argument('--jobs',type=int,default=2,choices=range(1,9))
args.add_argument('--pause',action='store_true')
args.add_argument('--resume',action='store_true')
cfg=args.parse_args()
out=cfg.build.resolve();out.mkdir(exist_ok=True,parents=True)
obj=out/'objects';logs=out/'logs';logs.mkdir(exist_ok=True)
pause=out/'PAUSE'
if cfg.pause:
    pause.touch();sys.exit(0)
if cfg.resume:pause.unlink(missing_ok=True)
lock=(out/'build.lock').open('a+b')
if os.name=='nt':
    import msvcrt
    msvcrt.locking(lock.fileno(),msvcrt.LK_NBLCK,1)
else:
    import fcntl
    fcntl.flock(lock.fileno(),fcntl.LOCK_EX|fcntl.LOCK_NB)
os.chdir(base)
lean=shutil.which(cfg.lean)
if not lean:raise SystemExit('Lean not found')
version=subprocess.check_output([lean,'--version'],text=True).strip()
if 'version 4.36.0' not in version:raise SystemExit(version)
deps=sorted(cfg.packages.resolve().glob('*/.lake/build/lib/lean'))
if not deps:raise SystemExit('Missing package cache. Run lake exe cache get first.')
env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[obj,*deps])),LEAN_NUM_THREADS='1')
shards=json.loads((base/'shards.json').read_text(encoding='utf8'))
rows=['Bloch.Rows.R%03d'%i for i in range(0,265,3)]
tiles=['Bloch.Tiles.T%03d'%i for i in range(75)]
shared=['Bloch.ArcCache',*tiles]
boxes=['Bloch.'+m for m in shards]
initial=['Bloch.'+m for m in ['Arithmetic','GeoArith','Tables','Tree','Composition','Analysis','DualSoundness',
    'Harmonics','Rounding','GeometrySoundness','Cover','MainProof','Endpoint']]+['AnalysisAudit']
final=['Bloch.Rows','Bloch.Root','Bloch.Replay','Solution','AxiomAudit']
modules=initial+rows+shared+boxes+final
src={m:base/(m.replace('.','/')+'.lean') for m in modules}
def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def objpath(m):return obj/(m.replace('.','/')+'.olean')
def fingerprint():return {m:digest(p) for m,p in src.items()}
inputs=fingerprint()
def stamp(ms):return hashlib.sha256((version+''.join(inputs[m] for m in ms)).encode()).hexdigest()
prefix=stamp(initial);total=stamp(modules)
# A change in any shared tile invalidates all cached box proofs.
tile_prefix=hashlib.sha256((prefix+inputs['Bloch.ArcCache']).encode()).hexdigest()
box_prefix=hashlib.sha256((tile_prefix+''.join(inputs[m] for m in tiles)).encode()).hexdigest()
def key(m):
    if m in final:return total
    if m in boxes:return box_prefix+inputs[m]
    if m in shared:return tile_prefix+inputs[m]
    return prefix+inputs[m]
def mark(m):return logs/(m+'.passed')
def cached(m):
    p=objpath(m)
    return m not in final and p.is_file() and mark(m).is_file() and mark(m).read_text()==key(m)+digest(p)
passed=set(m for m in modules if cached(m));active=set()
def report(state,note=''):
    nn=[shards[m[6:]] for m in boxes if m in passed]
    ri=sum(min(3,265-int(m[-3:])) for m in rows if m in passed)
    lines=[state, time.strftime('%Y-%m-%d %H:%M:%S'), 'PID: '+str(os.getpid()),version,
        'Dual rows: %d / 265'%ri,'Tile modules: %d / %d'%(len(passed.intersection(tiles)),len(tiles)),
        'Coverage modules: %d / 1417'%len(nn),
        'Covered leaves: %d / 19211'%sum(t[0] for t in nn),
        'Pruned leaves: %d / 12703'%sum(t[1] for t in nn),
        'Arcs: %d / 1618551'%sum(t[2] for t in nn),
        'Active: '+', '.join(sorted(active)),
        'Final axiom audit: '+('PASSED' if state=='VERIFIED' else 'NOT VERIFIED'),note]
    temp=out/'status.tmp';temp.write_text('\n'.join(lines)+'\n',encoding='utf8')
    for _ in range(10):
        try:temp.replace(out/'status.txt');break
        except PermissionError:time.sleep(0.1)
def run(m):
    p=objpath(m);p.parent.mkdir(exist_ok=True,parents=True)
    mark(m).unlink(missing_ok=True)
    t=time.monotonic()
    r=subprocess.run([lean,'-j1','-s65536','-o',p,src[m].relative_to(base).as_posix()],env=env,
        stdout=subprocess.PIPE,stderr=subprocess.STDOUT,
        creationflags=(subprocess.CREATE_NO_WINDOW|subprocess.BELOW_NORMAL_PRIORITY_CLASS) if os.name=='nt' else 0)
    log=logs/(m+'.log');log.write_bytes(r.stdout)
    if r.returncode or not p.exists() or b'uses `sorry`' in r.stdout:
        raise RuntimeError(f'{m} exit={r.returncode}; see {log}')
    if inputs[m]!=digest(src[m]):raise RuntimeError('Source changed during verification: '+m)
    mark(m).write_text(key(m)+digest(p))
    return time.monotonic()-t
def memory_mib():
    import ctypes as ct
    class MemoryStatus(ct.Structure):
        _fields_=[('length',ct.c_uint32),('load',ct.c_uint32)]+[
            (f,ct.c_uint64) for f in ('phys','free','commit','headroom','virt','avail','ext')]
    data=MemoryStatus()
    data.length=ct.sizeof(data)
    if not ct.windll.kernel32.GlobalMemoryStatusEx(ct.byref(data)):
        return 0,0
    return data.free >> 20,data.headroom >> 20

def geometry_limit(ceiling,current,free,headroom):
    # Back off at low memory. Leave room for another Lean process before growing.
    if free<800 or headroom<2048:return min(current,2)
    if free<1152 or headroom<3584:return min(current,4)
    if free<1408 or headroom<4608:return min(current,6)
    if free>=1920 and headroom>=5632:return min(current+1,ceiling)
    return current

def phase(names,n,adaptive=False):
    todo=iter(m for m in names if m not in passed)
    limit=min(n,4) if adaptive else n
    grow_after=time.monotonic()+5
    with ThreadPoolExecutor(n) as pool:
        futures={}
        while True:
            if adaptive:
                free,headroom=memory_mib()
                now=time.monotonic()
                target=geometry_limit(n,limit,free,headroom)
                if target<limit or (target>limit and now>=grow_after and len(futures)<=limit):
                    grow_after=now+(15 if target<limit else 5)
                    limit=target
                    with (out/'parallelism.log').open('a',encoding='utf8') as log:
                        print(time.strftime('%Y-%m-%d %H:%M:%S'),'limit',limit,
                              'available MiB',free,'commit headroom MiB',headroom,file=log)
            while not pause.exists() and len(futures)<limit:
                m=next(todo,None)
                if not m:break
                active.add(m);futures[pool.submit(run,m)]=m
            report('RUNNING' if not pause.exists() else 'PAUSING')
            if not futures:break
            for f in wait(futures,timeout=5 if adaptive else 20,return_when=FIRST_COMPLETED).done:
                m=futures.pop(f);active.remove(m);elapsed=f.result();passed.add(m)
                with (out/'progress.log').open('a',encoding='utf8') as log:
                    print(time.strftime('%Y-%m-%d %H:%M:%S'),m,round(elapsed,2),'s',file=log)
    if pause.exists():report('PAUSED');sys.exit(0)
try:
    report('STARTING')
    phase(initial,1)
    adaptive=os.name=='nt' and cfg.jobs>4
    phase(['Bloch.ArcCache'],1)
    phase(tiles,cfg.jobs,adaptive=adaptive)
    # Only one memory-intensive row at a time, interleaved with geometric checks.
    pending=[r for r in rows if r not in passed]
    todo=[b for b in boxes if b not in passed]
    row_jobs=cfg.jobs if cfg.jobs<=4 else 2
    while pending:
        group=[pending.pop(0)]+todo[:row_jobs-1]
        todo=todo[row_jobs-1:]
        phase(group,row_jobs)
    phase(todo,cfg.jobs,adaptive=adaptive)
    phase(final,1)
    if len(passed)!=len(modules) or inputs!=fingerprint():raise RuntimeError('Incomplete or changed input')
    audit=(logs/'AxiomAudit.log').read_text(encoding='utf8')
    for name in ['bloch_458','bloch_endpoint']:
        if f"'C57a.{name}' depends on axioms: [propext, Classical.choice, Quot.sound]" not in audit:
            raise RuntimeError('Unexpected axiom audit. See AxiomAudit.log')
    (out/'verified.txt').write_text('Source fingerprint: '+total+'\n'+audit,encoding='utf8')
    report('VERIFIED')
except BaseException as ex:
    if isinstance(ex,SystemExit) and ex.code==0:raise
    active.clear();report('FAILED',str(ex));raise
