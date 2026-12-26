"""Exact check of the local divergence inequality. Run python -B verify_gap.py."""
from math import comb
from fractions import Fraction as Q
from sympy.polys.fields import field
from sympy import QQ
R,t,v=field('t,v',QQ)
w,z=1-t,1-v
s,r=t/w,v/(w*z)
q=1+s**2
def uder(X):
    return t*w*X.diff(t)-t*v*z*X.diff(v)
def rder(X):
    return w*z*z*X.diff(v)
def net(nums):
    return sum(n*comb(2,i)*comb(2,j)*t**i*w**(2-i)*v**j*z**(2-j)
               for (i,j,n) in [(i,j,nums[3*i+j]) for i in range(3)
                                for j in range(3)])/10**6

F=net([118164,32537,3324,-101940,-42450,-14303,80893,36823,22389])
H=net([21629,-20144,54,-70559,-24231,3647,104679,55469,41007])
W=net([-1845060,-1971983,-1688218,-1252527,-1142356,-1151109,
       -612929,-715535,-703357])
B=862478*R.one/10**6+t*W
S=B/w**2
p=2088*z/10**6+z**2*F
f=t*p
h=r**2*f+s*H/w
g0,g1=r*uder(S)-q*rder(S),rder(S)
e2=2*f+r*rder(f)-g1**2/(8*S)
e1=r**2*uder(f)-q*r*rder(f)+r*rder(h)-g0*g1/(4*S)
e0=(r**2*(uder(h)-(uder(q)+q)*f)-q*(r*rder(h)+2*h)
    +(1-s**2)*(1-S)-10257*q/2000000-g0**2/(8*S))
A=8*B*e2/(t*z)
D=8*B*w**4*z*(e2*e0-e1**2/4)/t

def bernstein(g):
    if not g.denom.is_ground:
        raise ArithmeticError("not polynomial")
    a,b=g.numer.degrees()
    # Normalize by the (constant) denominator.
    d=g.denom.LC
    scale=Q(int(d.denominator),int(d.numerator))
    coeff=[(h,k,scale*Q(int(c.numerator),int(c.denominator))/
            (comb(a,h)*comb(b,k))) for (h,k),c in g.numer.items()]
    rows=[[sum(c*comb(i,h)*comb(j,k) for h,k,c in coeff if i>=h and j>=k)
           for j in range(b+1)] for i in range(a+1)]
    return rows
def split(rows):
    left,right=[],[]
    for row in rows:
        L,R=[],[]
        while row:
            L.append(row[0])
            R.append(row[-1])
            row=[(a+b)/2 for a,b in zip(row,row[1:])]
        left.append(L)
        right.append(R[::-1])
    return left,right
def transpose(rows):
    return list(zip(*rows))
def certify(rows,n=0):
    if min(map(min,rows))>=0 and min(rows[0][0],rows[-1][0])>0:
        return 1,n
    if n>=8:
        raise ArithmeticError("certificate failed")
    sub=[certify(transpose(U),n+1) for V in split(rows) for U in split(transpose(V))]
    return sum(a for a,b in sub),max(b for a,b in sub)
for key,g,expected in [('B',B,((3,2),1,0)),('A',A,((5,6),28,6)),('D',D,((12,13),352,8))]:
    rows=bernstein(g)
    if key=="B" and min(map(min,rows))!=Q(1373,50000):
        raise ArithmeticError("unexpected lower bound")
    result=(g.numer.degrees(),*certify(rows))
    if result!=expected:
        raise ArithmeticError((key,result))
    print(key,result)
print("Verified")
