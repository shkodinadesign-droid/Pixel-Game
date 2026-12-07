# Макс: ровные позы стойки (GPT-лист 4 позы, 12-07) вместо стойки v3. Остальные спрайты v3 не трогаются.
# Нарезка: b50_cut_idle.py (сетка ~11.55 px -> пиксели) + b50_build_idle.py (палитра, 32x48, ступни как в v3,
# второй кадр — выдох: всё выше шорт на 1 px ниже). Результат: art_incoming/max_v3/idle_straight/.
# Подключение: python3 tools/village/b50_max_idle_straight.py art_incoming/max_v3 max_farm_demo
import sys,os,re
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import png,gm_anim
A,P=sys.argv[1],sys.argv[2]
def rd(path):
    w,h,p=png.read(f'{A}/{path}.png'); return [[(c[:3]+(255,) if len(c)>3 and c[3]>=128 else (0,0,0,0)) for c in r] for r in p]
FEET=(9,43,22,47)
for d in ['down','up','left','right']:
    name=f'spr_max_idle_{d}'; y=f'{P}/sprites/{name}/{name}.yy'
    m=re.search(r'"parent":\{\s*"name":"([^"]+)",\s*"path":"([^"]+)"',open(y).read())
    gm_anim.sprite(P,name,[rd(f'idle_straight/max_idle_{d}_0{i}') for i in (1,2)],(0,0),FEET,30,folder=(m.group(1),m.group(2)))
    t=open(y).read(); open(y,'w').write(re.sub(r'"bboxMode":\d+','"bboxMode":2',t)); print(name)
