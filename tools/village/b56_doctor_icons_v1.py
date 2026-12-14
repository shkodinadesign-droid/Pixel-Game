# Иконки доктора от автора (art_incoming/doctor_icons_v1/doctor_icons_sheet.png, сетка 3x3 по 418 px) -> 32x32.
# Кадры заменяются внутри существующих спрайтов (имена те же); три колбы — новые спрайты, пока не используются.
# python3 tools/village/b56_doctor_icons_v1.py max_farm_demo [preview.png]
import sys,os,re
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import gm_res,png
from PIL import Image
P=sys.argv[1]; SRC='art_incoming/doctor_icons_v1/doctor_icons_sheet.png'; F=('Ui','folders/Sprites/Ui.yy')
MAP=[['spr_medkit_icon','spr_plantain_icon','spr_pharm_alcohol_icon'],
     ['spr_wax_icon','spr_recipe_plantain_icon','spr_plantain_balm_icon'],
     ['spr_vial_empty_icon','spr_vial_green_icon','spr_vial_purple_icon']]
sheet=Image.open(SRC).convert('RGBA'); new=[]; out={}
def icon(cell):
    bb=cell.split()[3].point(lambda a:255 if a>128 else 0).getbbox(); c=cell.crop(bb)
    k=30/max(c.size); c=c.resize((max(1,round(c.width*k)),max(1,round(c.height*k))),Image.BOX)
    im=Image.new('RGBA',(32,32),(0,0,0,0)); im.alpha_composite(c,((32-c.width)//2,(32-c.height)//2))
    px=im.load()
    for y in range(32):
        for x in range(32):
            r,g,b,a=px[x,y]; px[x,y]=(r,g,b,255) if a>=110 else (0,0,0,0)
    return im
for r in range(3):
    for c in range(3):
        name=MAP[r][c]; im=icon(sheet.crop((c*418,r*418,(c+1)*418,(r+1)*418))); out[name]=im
        img=[[im.getpixel((x,y)) for x in range(32)] for y in range(32)]
        d=f'{P}/sprites/{name}'
        if os.path.exists(d):
            y=open(f'{d}/{name}.yy').read()
            fid=re.findall(r'"name":"([0-9a-f-]{36})","resourceType":"GMSpriteFrame"',y)[0]
            lid=re.findall(r'"name":"([0-9a-f-]{36})","opacity"',y)[0]
            assert '"width":32' in y and '"height":32' in y, name
            png.write(f'{d}/{fid}.png',32,32,img); png.write(f'{d}/layers/{fid}/{lid}.png',32,32,img)
        else:
            gm_res.sprite(P,name,img,(0,0),(0,0,31,31),folder=F); new.append(name)
gm_res.add_to_yyp(P,new); print('заменены и новые',new)
if len(sys.argv)>2:
    pv=Image.new('RGBA',(9*72,72),(60,50,40,255))
    for i,n in enumerate([m for row in MAP for m in row]): pv.alpha_composite(out[n].resize((64,64),Image.NEAREST),(i*72+4,4))
    pv.save(sys.argv[2])
