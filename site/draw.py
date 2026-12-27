"""Regenerate both original drawings with Python's standard library."""
from pathlib import Path
from math import sin, cos, pi, acos, hypot

HERE=Path(__file__).resolve().parent
S=53.0
def pt(t,r):
    x,y=sin(t)+2*sin(2*t),cos(t)-2*cos(2*t)
    u,v=cos(t)+4*cos(2*t),-sin(t)+4*sin(2*t)
    k=r/hypot(u,v)
    return 230+S*(x-k*v), 207+S*(y+k*u)
def xy(v):
    return f'{v[0]:.2f},{v[1]:.2f}'
def contour(t,h,r,n):
    s=2*h/n
    def control(u,k):
        a,b,d=pt(u,r),pt(u+0.0001,r),pt(u-0.0001,r)
        return tuple(x+k*s*(y-z)/0.0006 for x,y,z in zip(a,b,d))
    a=t-h
    bits=['M'+xy(pt(a,r)),'C']
    for i in range(n):
        b=t-h+(i+1)*s
        bits.extend([xy(control(a,1)),xy(control(b,-1)),xy(pt(b,r))])
        a=b
    if h==pi:bits.append('Z')
    return ' '.join(bits)
def logo(small=False):
    col='#174d4b'
    body=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="'+('43 12 374 366' if small else '0 0 460 390')+'">']
    if not small:
        body.append('<g stroke="#b99367" fill="none" stroke-width=".9" opacity=".75"><circle cx="230" cy="207" r="143" stroke-dasharray="1 4"/>')
        for i in range(3):
            body.append(f'<g transform="rotate({i*120} 230 207)"><path stroke-dasharray="3 5" d="M230 9V372"/><path d="M223 14h14M230 9v10"/><circle cx="230" cy="350" r="2.2" fill="#b99367"/></g>')
        body.append('</g><circle cx="230" cy="207" r="2.35" fill="#ad6835"/>')
    def band(t,h):
        n=90 if h==pi else 10
        def line(rad,w,color):
            body.append(f'<path fill="none" d="{contour(t,h,rad,n)}" stroke="{color}" stroke-width="{w}"/>')
        if small:
            line(0,59,'#f9f8f3')
            line(0,33,col)
            return
        line(0,62,'#f9f8f3')
        line(0,50,'#f9f8f3')
        for i in range(-10,11):
            u=i/10
            r=.496*sin(u*1.383)
            w=1.35+.68*u+.38*abs(u)+.24*cos(u*pi)
            line(r,round(w,2),col)
    band(pi,pi)
    for i in range(3):
        band(acos(-.25)+i*2*pi/3,.216)
    body.append('</svg>')
    return '\n'.join(body)+'\n'
for small in [True,False]:
    (HERE/('knot.svg' if small else 'trefoil.svg')).write_bytes(logo(small).encode('ascii'))
