# Мэгги v2 (Maggie_32x56_GameMaker.zip, 12-07) -> те же спрайты: spr_maggie_idle_*, spr_maggie_walk_*, spr_magiie_walk_right.
# Холст 32x56, ступни на строке 55 — как раньше. Ходьба влево/вправо 8 кадров: playbackSpeed 60, чтобы цикл длился
# столько же, сколько прежние 4 кадра при image_speed 1/6 (ноги не скользят).
# Запуск: python3 tools/characters/maggie_v2.py art_incoming/maggie_v2 max_farm_demo
import sys,os,re
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','village')); import png,gm_anim
A,P=sys.argv[1],sys.argv[2]
def rd(path):
    w,h,p=png.read(f'{A}/{path}.png'); return [[(c[:3]+(255,) if len(c)>3 and c[3]>=128 else (0,0,0,0)) for c in r] for r in p]
def folder(name):
    m=re.search(r'"parent":\{\s*"name":"([^"]+)",\s*"path":"([^"]+)"',open(f'{P}/sprites/{name}/{name}.yy').read()); return (m.group(1),m.group(2))
BB=(1,1,30,55)
def save(name,frames,speed=30):
    gm_anim.sprite(P,name,frames,(0,0),BB,speed,folder=folder(name)); print(name,len(frames),speed)
for d in ['down','up','left','right']:
    save(f'spr_maggie_idle_{d}',[rd(f'idle/{d}/maggie_idle_{d}_01')])
for d,n in [('down',4),('up',4),('left',8)]:
    save(f'spr_maggie_walk_{d}',[rd(f'walk/{d}/maggie_walk_{d}_0{i}') for i in range(1,n+1)],60 if n==8 else 30)
save('spr_magiie_walk_right',[rd(f'walk/right/maggie_walk_right_0{i}') for i in range(1,9)],60)
# с дневником (obj_book_transfer): собрано из новой стойки влево + рука с книгой из прежнего спрайта
# (maggie_v2_diary_compose.py), холст 37x56, начало 5,0 — как было
gm_anim.sprite(P,'spr_maggie_idle_diary',[rd('extra/maggie_diary_left_01')],(5,0),(0,1,30,55),30,folder=folder('spr_maggie_idle_diary')); print('spr_maggie_idle_diary')
