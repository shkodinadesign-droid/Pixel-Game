# Нижний город: поиск отдельных предметов на листе (связные области непрозрачных пикселей)
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import png
def opaque(c): return len(c)>3 and c[3]>=200 and not (c[0]>170 and c[1]<80 and c[2]<80)   # без красной каймы
def comps(path,minpix=1500,step=1):
    w,h,p=png.read(path)
    seen=bytearray(w*h); out=[]
    for y in range(0,h):
        for x in range(0,w):
            if not seen[y*w+x] and opaque(p[y][x]):
                st=[(x,y)]; seen[y*w+x]=1; n=0; x0=x1=x; y0=y1=y
                while st:
                    a,b=st.pop(); n+=1
                    if a<x0:x0=a
                    if a>x1:x1=a
                    if b<y0:y0=b
                    if b>y1:y1=b
                    for c,d in ((a+1,b),(a-1,b),(a,b+1),(a,b-1)):
                        if 0<=c<w and 0<=d<h and not seen[d*w+c] and opaque(p[d][c]): seen[d*w+c]=1; st.append((c,d))
                if n>=minpix: out.append((x0,y0,x1,y1,n))
    return w,h,p,out
if __name__=='__main__':
    w,h,p,o=comps(sys.argv[1],int(sys.argv[2]) if len(sys.argv)>2 else 1500)
    o.sort(key=lambda t:(t[1]//120,t[0]))
    for i,c in enumerate(o): print(i,c)
