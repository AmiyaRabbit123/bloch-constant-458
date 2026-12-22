"""Second replay of a 57a certificate, Python 3.10+ standard library only.

No import of the generator or upstream checker. Exact Gaussian integer powers,
dyadic outward bounds and exact rational grid points; no floats or solver.
"""
import gzip, json, sys
from fractions import Fraction
from math import isqrt, factorial, prod
from pathlib import Path

if not __debug__:
    raise SystemExit('Assertions required; do not use -O.')

Q, D, P, K, M = 2**36, 2**30, 2**144, 192, 360
N = M*4

def up(n,d): return -((-n)//d)
def norm(x,y): return isqrt(x*x+y*y-1)+1 if x or y else 0
def dotmin(a,l,h): return min(a*l,a*h)
def times(u,v,x,y): return u*x-v*y,u*y+v*x

# B_k <= (e/2)(k+2); verify an upper bound for e/2 once by summing
# through 18! and bounding the remaining terms by a geometric series.
E = 1359141
assert sum(Fraction(1,factorial(k)) for k in range(19))+Fraction(1,18*factorial(18)) < Fraction(2*E,10**6)
def tail(w,r):
    # P times w * sum_{k>K} E/10^6 * (k+2) * (r/D)^k, w scaled by Q D^2.
    assert 0 <= r < D
    return up(P*w*E*r**(K+1)*((K+3)*D-(K+2)*r),10**6*Q*D**(K+2)*(D-r)**2)

bk=[0]*4+[isqrt(P*P*(k+2)**(k+2)//(4*k**k))+1 for k in range(4,K+1)]
amp=[(isqrt(P*P//3) if k%2==0 else P)//(3**((k+1)//2)*(k+1)) for k in range(K+1)]

def dual(samples,deg,ct=0,st=0):
    assert deg in (3,4) and ct*ct+st*st<=D*D and samples
    rx=[0]*(K+1);ry=[0]*(K+1);loss=0
    for w,x,y,a,b in samples:
        assert w>0 and x*x+y*y<D*D and a*a+b*b<=D*D
        s=w*(D*D-x*x-y*y)
        loss+=w*(P//Q)+tail(s,norm(x,y))
        u,v=s*a,s*b
        for j in range(K+1):
            rx[j]+=u;ry[j]+=v
            u,v=times(u,v,x,y)
    if ct or st:
        # r0^(k+1)/(k+1) <= (3/5)^k. Use the same safe majorant.
        loss+=tail(Q*D*D,up(3*D,5))
    coeff=[]
    for k,(x,y) in enumerate(zip(rx,ry)):
        den=Q*D**(k+3)
        a=x*P//den+amp[k]*ct//D
        b=y*P//den-amp[k]*st//D
        # Each complex coefficient has norm error < 5/P:
        # two complex floors and one amplitude floor, with |tilt|<=1.
        if k<=deg: coeff.append((a,b))
        else: loss+=up(bk[k]*(norm(a,b)+5),P)
    return loss-coeff[0][0]+5,coeff[2:]

def point(j):
    q,t=divmod(j,M);x=M*M-t*t;y=2*M*t;d=M*M+t*t
    for _ in range(q):x,y=-y,x
    assert x*x+y*y==d*d
    return x,y,d

points=[point(j) for j in range(N+1)]
assert points[-1]==points[0]
prefix=[0]
for j in range(N):
    x,y,d=points[j];xx,yy,dd=points[j+1]
    assert x*yy-y*xx>0 and x*xx+y*yy>0
    prefix.append(prefix[-1]+up(P*2*M,M*M+(j%M)**2))

def endpoint(row,sign,j,box,cx,cy):
    ct,st,constant,coefs,_=row
    x,y,d=points[j];u,v=times(x,y,ct,sign*st)
    result=constant-up(P*(u*cx+v*cy),D*d*Q)
    a,b,c=x,y,d
    for k,(r,s) in enumerate(coefs,2):
        a,b=times(a,b,x,y);c*=d
        u,v=times(r,sign*s,a,b)
        h=0 if k==2 else 4*k-10
        result+=dotmin(u,box[h],box[h+1])//(Q*c)
        if k!=2:result+=dotmin(-v,box[h+2],box[h+3])//(Q*c)
    return result

def verify(data,target):
    def check_types(t):
        if isinstance(t,list):
            for x in t:check_types(x)
        elif isinstance(t,dict):
            for x in t.values():check_types(x)
        else:assert type(t) in (int,str)
    check_types(data)
    assert data['version']==2 and Fraction(data['target_num'],data['target_den'])==target
    assert (data['c3_cap_num'],data['c3_cap_den'])==(331,100)
    b3=up(331*Q,100);b4=27*Q//4
    # Use rotation before fixing the phase of c2.
    cost,(a,b)=dual(data['c3_cap_samples'],3)
    denominator=isqrt(b[0]**2+b[1]**2)-5
    assert denominator>0 and 100*(cost+norm(*a)+5)<=331*denominator
    cost,(a,b)=dual(data['origin_samples'],3,D,0)
    origin=-cost-norm(*a)-5-up((norm(*b)+5)*b3,Q)
    assert origin>0
    err={3:5*(1+4),4:5*(1+4+7)}
    caps=[];planes=[]
    for row in data['caps']:
        deg=row['deg'];cost,cs=dual(row['samples'],deg)
        coeffs=[cs[0][0]]
        for x,y in cs[1:]:coeffs.extend((x,-y))
        caps.append((cost+err[deg],coeffs))
    for row in data['mins']:
        deg,ct,st=row['deg'],row['ct'],row['st']
        cost,cs=dual(row['samples'],deg,ct,st)
        planes.append((ct,st,-cost-err[deg],cs,[k*k*norm(*c) for k,c in enumerate(cs,2)]))
    print('Dual checks: caps',len(caps),'minorants',len(planes),'origin lower (1e-9)',origin*10**9//P,flush=True)
    root=[-Q,0,0,b3,0,b3,-b4,b4,-b4,b4]
    queue=[(data['tree'],root)]
    covered=pruned=volume=arcs=0;minimum=(P,);cut=up(P*target.numerator,target.denominator)
    while queue:
        node,box=queue.pop();tag=node[0]
        if tag=='S':
            _,h,m,left,right=node
            assert 0<=h<5 and box[2*h]<m<box[2*h+1]
            l=box.copy();r=box.copy();l[2*h+1]=r[2*h]=m
            queue.extend([(right,r),(left,l)]);continue
        volume+=prod(b-a for a,b in zip(box[::2],box[1::2]))
        if tag=='P':
            _,deg,i=node
            if i==-1:assert box[2]**2+box[4]**2>b3**2
            else:
                assert 0<=i<len(caps)
                rhs,c=caps[i]
                assert sum(dotmin(a,l,h) for a,l,h in zip(c,box[::2],box[1::2]))>rhs*Q
            pruned+=1;continue
        assert tag=='L'
        _,deg,x,y,spans=node
        assert (x*x+y*y)*P**2<origin**2*Q**2
        bounds=[max(abs(l),abs(h)) for l,h in zip(box[::2],box[1::2])]
        radii=[bounds[0],norm(*bounds[1:3]),norm(*bounds[3:5])]
        left=0
        for right,i,flip in spans:
            assert left<right<=N and 0<=i<len(planes) and flip in (0,1)
            row=planes[i];sgn=1-2*flip
            a=endpoint(row,sgn,left,box,x,y);b=endpoint(row,sgn,right,box,x,y)
            curvature=P*norm(x,y)+sum(r*s for r,s in zip(radii,row[-1]))
            loss=up(curvature*(prefix[right]-prefix[left])**2,8*Q*P*P)
            bound=min(a,b)-loss
            assert bound>=cut,('arc',covered,left,right,i,bound*10**12//P)
            minimum=min(minimum,(bound,covered,left,right,i,flip));arcs+=1;left=right
        assert left==N
        covered+=1
    assert volume==Q*b3*b3*(2*b4)**2
    print('Leaves',covered,'pruned',pruned,'arcs',arcs)
    print('Minimum floor in 1e-12 units:',minimum[0]*10**12//P,'(leaf, start, end, plane, flip)',minimum[1:])
    print('Integer replay PASS:',target)

if __name__=='__main__':
    path=Path(sys.argv[1]);goal=Fraction(sys.argv[2])
    verify(json.loads(gzip.decompress(path.read_bytes())),goal)
