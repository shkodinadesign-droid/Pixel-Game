# Джастин v2 (Justin_32x56_GameMaker.zip, 12-08; имена файлов верные) -> прежние спрайты + новые стойки.
# spr_justin_idle_down (1 кадр), spr_justin_walk_down / spr_justin_idle_walk_up_strip4 (4), ходьба вбок 8 кадров
# (spr_justin_idle_walk_left_strip4 / spr_justin_idle_walk_rightt_strip4, playbackSpeed 60 — цикл прежней длины);
# новые spr_justin_idle_left / _right / _up. Холст 32x56, начало — левый верх, как было.
# Запуск: python3 tools/characters/justin_v2.py art_incoming/justin_v2/frames max_farm_demo
import sys,os,re
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','village')); import png,gm_anim
A,P=sys.argv[1],sys.argv[2]
def rd(path):
    w,h,p=png.read(f'{A}/{path}.png'); return [[(c[:3]+(255,) if len(c)>3 and c[3]>=128 else (0,0,0,0)) for c in r] for r in p]
def folder(name):
    m=re.search(r'"parent":\{\s*"name":"([^"]+)",\s*"path":"([^"]+)"',open(f'{P}/sprites/{name}/{name}.yy').read()); return (m.group(1),m.group(2))
F=folder('spr_justin_idle_down'); BB=(1,1,30,55)
def save(name,frames,speed=30):
    gm_anim.sprite(P,name,frames,(0,0),BB,speed,folder=F); print(name,len(frames),speed)
for d in ['down','left','right','up']:
    save(f'spr_justin_idle_{d}',[rd(f'idle/{d}/justin_idle_{d}_01')])
save('spr_justin_walk_down',[rd(f'walk/down/justin_walk_down_0{i}') for i in range(1,5)])
save('spr_justin_idle_walk_up_strip4',[rd(f'walk/up/justin_walk_up_0{i}') for i in range(1,5)])
save('spr_justin_idle_walk_left_strip4',[rd(f'walk/left/justin_walk_left_0{i}') for i in range(1,9)],60)
save('spr_justin_idle_walk_rightt_strip4',[rd(f'walk/right/justin_walk_right_0{i}') for i in range(1,9)],60)
