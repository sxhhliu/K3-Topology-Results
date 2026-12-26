"""K3 3.12   python -B verify_triangles.py   Standard library only."""
from fractions import Fraction as Q
from math import isqrt

# Rows i=1,...,12 in the order j=0,...,12-i. Units 10^-9.
heights = [
    [11207,585822,1426743,2397602,3427817,4482626,5543524,6594931,7610672,8535884,9258970,8149502],
    [414776,1889286,3758460,5813093,7949259,10116090,12282658,14411159,16424856,18159351,16324332],
    [1449198,4057367,7094417,10326329,13641116,16982877,20307384,23538093,26503567,24262980],
    [3302821,7213566,11530107,16027222,20601207,25196227,29747244,34108976,31792543],
    [6129144,11471025,17168591,23027592,28963000,34920804,40801829,38808729],
    [10061890,16946029,24134223,31477942,38920294,46413253,45241731],
    [15230503,23773606,32591516,41595004,50774862,51029368],
    [21777869,32128795,42774796,53713007,56099721],
    [29883770,42259604,55040251,60358022],
    [39803676,54541566,63673699],
    [51949249,65867324],
    [66697240],
]
N = 12
D = 10**16
def lower_sqrt(x):
    assert x >= 0
    return Q(isqrt((x.numerator*D*D)//x.denominator), D)

def upper_sqrt(x):
    return lower_sqrt(x)+Q(1,D)

def h(p,q):
    return 1-p[0]*q[0]-3*p[1]*q[1]-5*p[2]*q[2]

P = {}
for i in range(N+1):
    for j in range(N+1-i):
        k = N-i-j
        # An arbitrary rational weight close to 3/sqrt(5).
        a = Q(13416407865,10**10)*i
        d = k+a+2*j
        y = Q(j,2)/d
        z = Q(heights[i-1][j],10**9) if i else Q(0)
        x = Q(3,4)-Q(5,4)*z if k==0 else (Q(2,3)*a+Q(3,2)*j)/d
        p = P[i,j] = (x,y,z)
        assert h(p,p)>0
        assert y>=0 and x>=3*y and 4*x+5*z<=3 and 2*x+6*y-5*z<=3
        assert (j != 0 or y==0) and (i != 0 or (x==3*y and z==0))
        assert (k != 0 or 4*x+5*z==3)

def bound(p,q,r):
    a,b,c = h(p,p),h(q,q),h(r,r)
    d,e,f = h(p,q),h(q,r),h(r,p)
    det = a*b*c + 2*d*e*f - a*e*e - b*f*f - c*d*d
    assert det>0 and min(d,e,f)>0
    denom = lower_sqrt(a*b*c)+d*lower_sqrt(c)+e*lower_sqrt(a)+f*lower_sqrt(b)
    t = 2*upper_sqrt(det)/denom
    return -(-t.numerator*D//t.denominator)

B = []
for i in range(N):
    for j in range(N-i):
        B.append(bound(P[i,j],P[i+1,j],P[i,j+1]))
        if i+j+2<=N:
            B.append(bound(P[i+1,j+1],P[i+1,j],P[i,j+1]))

assert len(B)==144 and len(P)==91
print("vertices",len(P),"triangles",len(B))
print("upper numerator",24*sum(B),"denominator",D)
assert 24*sum(B)==68677996547907912
assert Q(24*sum(B),D)<Q(1717,250)
print("verified: genus two area < 1717/250")
