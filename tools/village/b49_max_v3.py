# Макс v3 (art_incoming/max_v3 = Max_v3_32x48_GameMaker.zip): плотнее и крупнее (рост 46 из 48, голова больше,
# толстый контур). Те же размеры холстов и та же раскладка, что у v2 — подключение как в b47_max_v2.py, под теми же
# именами спрайтов. Отличия от v2: «сидит» — анфас без табурета (ничего не стирается), «спит» — уже вид сверху,
# головой на подушке (без поворота).
# Привязка (начало стойки 32x48 — левый верх): ступни стойки анфас — середина x 15.5, в профиль — 17.5.
#   кофе, радость, позы, сидит — по середине ступней/корпуса; полив и копание — по задней (опорной) ноге.
import sys,os,re
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import png,gm_anim
A,P=sys.argv[1],sys.argv[2]
def rd(path):
    w,h,p=png.read(f'{A}/{path}.png'); return [[(c[:3]+(255,) if len(c)>3 and c[3]>=128 else (0,0,0,0)) for c in r] for r in p]
def shift(img,dx):
    W=len(img[0]); return [[(r[x-dx] if 0<=x-dx<W else (0,0,0,0)) for x in range(W)] for r in img]
def flip(img): return [list(reversed(r)) for r in img]
def folder_of(name):
    y=f'{P}/sprites/{name}/{name}.yy'
    if os.path.exists(y):
        m=re.search(r'"parent":\{\s*"name":"([^"]+)",\s*"path":"([^"]+)"',open(y).read())
        if m: return (m.group(1),m.group(2))
    return ('Max','folders/Sprites/characters/Max.yy')
FEET=(9,43,22,47)                           # маска по ступням — как была (столкновения не меняются)
def save(name,frames,origin,speed=30,bbox=None):
    f=folder_of(name); W,H=len(frames[0][0]),len(frames[0])
    gm_anim.sprite(P,name,frames,origin,bbox or (0,0,W-1,H-1),speed,folder=f)
    y=f'{P}/sprites/{name}/{name}.yy'; t=open(y).read()
    if bbox: t=re.sub(r'"bboxMode":\d+','"bboxMode":2',t)
    open(y,'w').write(t); print(name,W,'x',H,len(frames),'origin',origin)
for d in ['down','up','left','right']:
    save(f'spr_max_idle_{d}',[rd(f'idle/{d}/max_idle_{d}_0{i}') for i in (1,2)],(0,0),30,FEET)
    save(f'spr_max_walk_{d}',[rd(f'walk/{d}/max_walk_{d}_0{i}') for i in (1,2,3,4)],(0,0),24,FEET)
save('spr_max_walk_right_alt',[rd(f'walk_alternate/right_8_frames/max_walk_right_alt_0{i}') for i in range(1,9)],(0,0),24,FEET)
# кофе: ступни 26..41 / 27..42 -> второй кадр на 1 px влево
c1=rd('actions/coffee/max_coffee_01'); c2=shift(rd('actions/coffee/max_coffee_02'),-1)
save('spr_max_drink_strip4',[c1,c1,c2,c2,c2,c1],(18,0),30)       # держит 40, пьёт 60, держит 20 (image_speed 0.05)
save('spr_max_joy',[rd('actions/joy/max_joy_01'),rd('actions/joy/max_joy_02')],(16,0),30)
# полив: ступни 16..31 в обоих кадрах (середина 23.5)
w1=rd('actions/water/max_water_01'); w2=rd('actions/water/max_water_02')
save('spr_max_water_right',[w1,w2],(6,0),30)
save('spr_max_water_left',[flip(w1),flip(w2)],(26,0),30)        # зеркально: ступни 39.5, стойка влево 13.5
# копание: задняя нога 10 -> 14 во втором кадре -> второй кадр на 4 px влево; середина стойки 18.5
d1=rd('actions/dig/max_dig_01'); d2=shift(rd('actions/dig/max_dig_02'),-4)
save('spr_max_dig_right',[d1,d2],(1,0),30)
save('spr_max_dig_left',[flip(d1),flip(d2)],(31,0),30)          # зеркально: 44.5 - 13.5
# сидит (анфас, без табурета): сиденье — строка 35 кадра; scr_sit ставит попу на y+44 -> начало y = 35-44 = -9
s=rd('actions/sit/max_sit_01')
save('spr_max_sit_down',[s],(16,-9),30)
save('spr_max_sit_down2',[s],(16,-9),30)
# спит: вид сверху, голова на подушке; obj_bed ставит Макс по своей точке (см. Step кровати)
save('spr_max_sleep',[rd('actions/sleep/max_sleep_01')],(0,0),30)
save('spr_max_gesture',[rd('dialogue/gestures/max_rest'),rd('dialogue/gestures/max_present'),
                        rd('dialogue/gestures/max_open_arms'),rd('dialogue/gestures/max_brush_bangs')],(16,0),30)
# 12-07: портрет оставлен прежний (112x112 x5) по просьбе автора; стойка — b50_max_idle_straight.py
# save('spr_max_face',[rd(f'dialogue/portraits/max_{n}') for n in ['neutral','happy','thinking','surprised','wink']],(0,0),1)
