# Новая Макс (art_incoming/max_v2 = Max_GameMaker_Frames.zip): кадры уже пиксельные в игровом размере, без масштаба.
# Существующие спрайты обновляются ПОД ТЕМИ ЖЕ ИМЕНАМИ (их получают все сцены, где спрайт назначается напрямую):
#   spr_max_idle_* (2 кадра), spr_max_walk_* (4), spr_max_drink_strip4 (кофе: держит -> пьёт -> держит, 6 кадров),
#   spr_max_sit_down / _down2 (сидит; табурет убран — садится на стул или скамейку), spr_max_face (портреты 64x64:
#   0 спокойная, 1 радость, 2 задумчивость, 3 удивление, 4 подмигивает).
# Новые: spr_max_water_right/left, spr_max_dig_right/left (замах -> рабочая фаза), spr_max_joy (кулачки -> прыжок),
#   spr_max_sleep (лежит на боку, повернута головой на подушку — под вертикальную кровать в доме),
#   spr_max_gesture (позы в диалоге: 0 спокойно, 1 показывает, 2 руки в стороны, 3 поправляет чёлку),
#   spr_max_walk_right_alt (запасной цикл вправо из 8 кадров — пока без события).
# Привязка широких кадров 64x48: Макс стоит там же, где в стойке 32x48 (начало стойки — левый верх, ступни x 11..19):
#   анфас — по середине корпуса, полив и копание — по опорной ноге (кадры внутри спрайта сдвинуты так, чтобы нога не ехала).
import sys,os,re
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import png,gm_anim
A,P=sys.argv[1],sys.argv[2]
def rd(path): w,h,p=png.read(f'{A}/{path}.png'); return [[(c[:3]+(255,) if c[3]>=128 else (0,0,0,0)) for c in r] for r in p]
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
    bb=bbox or (0,0,W-1,H-1)
    gm_anim.sprite(P,name,frames,origin,bb,speed,folder=f)
    y=f'{P}/sprites/{name}/{name}.yy'; t=open(y).read()
    if bbox: t=re.sub(r'"bboxMode":\d+','"bboxMode":2',t)
    open(y,'w').write(t); print(name,W,'x',H,len(frames),'origin',origin,'folder',f[0])
# ---------- стойка и ходьба ----------
for d in ['down','up','left','right']:
    save(f'spr_max_idle_{d}',[rd(f'idle/{d}/max_idle_{d}_0{i}') for i in (1,2)],(0,0),30,FEET)
    save(f'spr_max_walk_{d}',[rd(f'walk/{d}/max_walk_{d}_0{i}') for i in (1,2,3,4)],(0,0),24,FEET)
save('spr_max_walk_right_alt',[rd(f'walk_alternate/right_8_frames/max_walk_right_alt_0{i}') for i in range(1,9)],(0,0),24,FEET)
# ---------- кофе: держит кружку -> подносит ко рту (кадр 2 сдвинут на 2 px, ступни на месте) ----------
c1=rd('actions/coffee/max_coffee_01'); c2=shift(rd('actions/coffee/max_coffee_02'),2)
save('spr_max_drink_strip4',[c1,c1,c2,c2,c2,c1],(18,0),30)      # image_speed 0.05 x 120 кадров: держит 40, пьёт 60, держит 20
# ---------- радость: кулачки -> прыжок с поднятыми руками ----------
save('spr_max_joy',[rd('actions/joy/max_joy_01'),shift(rd('actions/joy/max_joy_02'),1)],(16,0),30)
# ---------- полив и копание (вправо; влево — зеркально) ----------
w1=rd('actions/water/max_water_01'); w2=shift(rd('actions/water/max_water_02'),7)   # опорная (задняя) нога на месте
save('spr_max_water_right',[w1,w2],(13,0),30)
save('spr_max_water_left',[flip(w1),flip(w2)],(63-29-15,0),30)
d1=rd('actions/dig/max_dig_01'); d2=shift(rd('actions/dig/max_dig_02'),3)
save('spr_max_dig_right',[d1,d2],(7,0),30)
save('spr_max_dig_left',[flip(d1),flip(d2)],(63-22-16,0),30)
# ---------- сидит: табурет убран (дерево слева под Макс), сиденье стула — на уровне попы (строка 38) ----------
s=rd('actions/sit/max_sit_01')
for y in range(34,48):
    for x in range(18,33):
        c=s[y][x]
        if not c[3]: continue
        blue = c[2] > c[0] + 10                                     # шорты
        skin = c[0] > 200 and c[1] > 150 and c[2] > 110             # ноги
        white= c[0] > 225 and c[1] > 225 and c[2] > 225             # носки
        if not (blue or skin or white): s[y][x] = (0,0,0,0)
save('spr_max_sit_down',[s],(16,-6),30)
save('spr_max_sit_down2',[shift(s,0)],(16,-6),30)
# ---------- сон: лежит на боку (голова слева) -> поворот на 90° по часовой: голова на подушке вверху ----------
sl=rd('actions/sleep/max_sleep_01'); H,W=len(sl),len(sl[0])
rot=[[sl[H-1-xx][yy] for xx in range(H)] for yy in range(W)]      # новое (x=xx, y=yy): из (x=yy, y=H-1-xx)
ys=[y for y in range(len(rot)) if any(c[3] for c in rot[y])]; xs=[x for x in range(len(rot[0])) if any(r[x][3] for r in rot)]
rot=[r[xs[0]:xs[-1]+1] for r in rot[ys[0]:ys[-1]+1]]
save('spr_max_sleep',[rot],(0,0),30)
# ---------- позы в диалоге ----------
save('spr_max_gesture',[rd('dialogue/gestures/max_rest'),rd('dialogue/gestures/max_present'),
                        rd('dialogue/gestures/max_open_arms'),rd('dialogue/gestures/max_brush_bangs')],(17,0),30)
# ---------- портреты ----------
save('spr_max_face',[rd(f'dialogue/portraits/max_{n}') for n in ['neutral','happy','thinking','surprised','wink']],(0,0),1)
