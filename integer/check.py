"""Compare a new geometrical witness against the original v3 data and replay both ways."""
import gzip
import hashlib
import json
import sys
from fractions import Fraction
from pathlib import Path

if not __debug__:
    sys.exit('Run without -O.')
here=Path(__file__).resolve().parent
up=here/'theslyprofessor-c57a-bloch-lb-v3-4e9039f'
sys.path[:0]=[str(up),str(here)]
base=up/'c57a_lb_v3_cert.json.gz'
orig=up/'verify_c57a_lb_v3.py'
assert hashlib.sha256(base.read_bytes()).hexdigest()=='0ee8a30f024dc13152276466e9c062abd79ad2e15c32cba423a36f3635799bf6'
assert hashlib.sha256(orig.read_bytes()).hexdigest()=='4176afc63321ec4208fa85c2cb1c2d77663fe56a6c15f7080ab2f6ce5edbf691'
import verify_c57a_lb_v3 as v
import replay

def inspect(old,new):
    if old[0]=='S':
        assert old[:3]==new[:3]
        return tuple(a+b for a,b in zip(inspect(old[3],new[3]),inspect(old[4],new[4])))
    if old[0]=='P':
        assert old==new
        return (0,0,0,0)
    assert old[0]=='L'
    return (1,int(new[0]=='S'),int(new[0]=='P'),int(new[0]=='L' and old[2:4]!=new[2:4]))

def check(goal):
    goal=Fraction(goal)
    n=goal*10**6
    assert n.denominator==1 and goal>Fraction(453,1000)
    file=here/f'cert{n.numerator}.json.gz'
    print(file.name,hashlib.sha256(file.read_bytes()).hexdigest(),flush=True)
    data=json.loads(gzip.decompress(file.read_bytes()))
    old=json.loads(gzip.decompress(base.read_bytes()))
    def fixed(x):return {k:a for k,a in x.items() if k not in ('target_num','target_den','tree','caps')}
    assert fixed(old)==fixed(data)
    assert data['caps'][:len(old['caps'])]==old['caps']
    extra=data['caps'][len(old['caps']):]
    assert len(extra)==12
    assert extra==[row for path in ('added.json','third.json','more.json') for row in json.loads((here/path).read_text())]
    print('Appended constraints:',len(extra))
    print('Old leaves / split / directly pruned / recentered without splitting:',inspect(old['tree'],data['tree']))
    consts=v.build_constants()
    v.TARGET_NUM=goal.numerator;v.TARGET_DEN=goal.denominator
    v.TARGET_Q=v.ceil_div(v.Q*goal.numerator,goal.denominator)
    result=v.verify_certificate_dict(data,consts)
    print('Upstream integer verifier PASS',goal,result[0],flush=True)
    try:
        v.verify_tree(old['tree'],*result[1:],consts,v.TARGET_Q)
    except ValueError as err:
        assert 'failed target' in str(err)
        print('Old geometry rejected at new target:',err)
    else:raise AssertionError('Old witness passed: check novelty')
    controls=v.run_negative_controls(data,consts,*result)
    assert len(controls)==8 and all(passed for name,passed in controls)
    print('Negative controls rejected:',len(controls),flush=True)
    replay.verify(data,goal)

if __name__=='__main__':
    if len(sys.argv)>2:sys.exit('Usage: python -B check.py [0.458]')
    check(sys.argv[1] if len(sys.argv)==2 else '0.458')
