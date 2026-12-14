# Медовая лавка и окно травника — графика автора (Honey_Herbalist_GameMaker.zip, 12-14; art_incoming/honey_herbalist_v1).
# Временные кадры из b55 заменяются внутри тех же спрайтов (имена в коде не меняются):
#   spr_honey_icon, spr_ivan_chai_icon (= fireweed), spr_ivan_tea_icon (= fireweed_tea), spr_honey_balm_icon,
#   spr_herbal_mortar (пустая ступка), spr_herbal_mortar_lit (с отваром) — 136x120, рисуются от левого верхнего угла.
# Новые: spr_recipe_ivan_tea_icon, spr_recipe_honey_balm_icon (свитки у доктора), spr_bear_face 112x112 x6
#   (0 спокоен, 1 смеётся, 2 задумался, 3 удивился, 4 подмигивает, 5 показывает мёд) — гладкий портрет в диалоге.
# python3 tools/village/b57_honey_herbalist_v1.py art_incoming/honey_herbalist_v1 max_farm_demo
import sys,os,re
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import gm_res,gm_anim,png
from PIL import Image
A,P=sys.argv[1],sys.argv[2]; F=('Ui','folders/Sprites/Ui.yy'); new=[]
def hard(path):
    im=Image.open(f'{A}/{path}').convert('RGBA'); px=im.load(); w,h=im.size
    return [[(px[x,y][:3]+(255,)) if px[x,y][3]>=128 else (0,0,0,0) for x in range(w)] for y in range(h)]
def replace(name,img):
    d=f'{P}/sprites/{name}'; y=open(f'{d}/{name}.yy').read()
    fid=re.findall(r'"name":"([0-9a-f-]{36})","resourceType":"GMSpriteFrame"',y); assert len(fid)==1,name; fid=fid[0]
    lid=re.findall(r'"name":"([0-9a-f-]{36})","opacity"',y)[0]
    w,h=len(img[0]),len(img); assert f'"width":{w},' in y and f'"height":{h},' in y,(name,w,h)
    png.write(f'{d}/{fid}.png',w,h,img); png.write(f'{d}/layers/{fid}/{lid}.png',w,h,img); print('заменён',name)
for name,src in [('spr_honey_icon','items_32x32/spr_honey_icon.png'),('spr_ivan_chai_icon','items_32x32/spr_fireweed_icon.png'),
                 ('spr_ivan_tea_icon','items_32x32/spr_fireweed_tea_icon.png'),('spr_honey_balm_icon','items_32x32/spr_honey_balm_icon.png'),
                 ('spr_herbal_mortar','herbalist_136x120/spr_mortar_empty.png'),('spr_herbal_mortar_lit','herbalist_136x120/spr_mortar_decoction.png')]:
    replace(name,hard(src))
for name,src in [('spr_recipe_ivan_tea_icon','items_32x32/spr_recipe_fireweed_icon.png'),('spr_recipe_honey_balm_icon','items_32x32/spr_recipe_honey_balm_icon.png')]:
    if not os.path.exists(f'{P}/sprites/{name}'): gm_res.sprite(P,name,hard(src),(0,0),(0,0,31,31),folder=F); new.append(name)
# гладкий портрет: мягкая альфа сохраняется (как spr_doctor_face)
im=Image.open(f'{A}/strips/spr_honey_bear_face_strip6.png').convert('RGBA'); W=im.size[0]//6; fr=[]
for i in range(6):
    c=im.crop((i*W,0,(i+1)*W,im.size[1])); px=c.load()
    fr.append([[px[x,y] if px[x,y][3]>=8 else (0,0,0,0) for x in range(W)] for y in range(c.size[1])])
gm_anim.sprite(P,'spr_bear_face',fr,(0,0),(0,0,W-1,im.size[1]-1),1,folder=('characters','folders/Sprites/characters.yy')); new.append('spr_bear_face')
gm_res.add_to_yyp(P,new); print('новых',new)
