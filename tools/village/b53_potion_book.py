# Котелок Сони: окно — книга дневника (вкладка «Инвентарь»), перекрашенная в фиолетовый, как b52.
# python3 tools/village/b53_potion_book.py max_farm_demo [preview.png]
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import gm_res
from b52_cauldron_ui_lib import frame,purple
from PIL import Image
P=sys.argv[1]; F=('Ui','folders/Sprites/Ui.yy'); new=[]; out={}
def put(name,im):
    if not os.path.exists(f'{P}/sprites/{name}'):
        px=im.load(); w,h=im.size
        gm_res.sprite(P,name,[[px[x,y] for x in range(w)] for y in range(h)],(0,0),(0,0,w-1,h-1),folder=F); new.append(name)
    out[name]=im
for src,dst in [('spr_diary_bg','spr_potion_book_bg'),
                ('spr_ui_inventory_slot_empty','spr_potion_slot_empty'),('spr_ui_inventory_slot_item','spr_potion_slot_item'),
                ('spr_ui_inventory_slot_hover','spr_potion_slot_hover'),('spr_ui_inventory_slot_selected','spr_potion_slot_selected'),
                ('spr_ui_inventory_item_preview_96x96','spr_potion_preview'),('spr_ui_quantity_label_200x28','spr_potion_qty_label'),
                ('spr_ui_recipe_category_active','spr_potion_btn'),('spr_ui_recipe_category_inactive','spr_potion_btn_off'),
                ('spr_ui_count_badge','spr_potion_badge')]:
    put(dst,purple(frame(P,src)))
gm_res.add_to_yyp(P,new); print('новых',new)
if len(sys.argv)>2:
    bg=out['spr_potion_book_bg']; pv=Image.new('RGBA',(bg.size[0],bg.size[1]+60),(30,30,30,255)); pv.alpha_composite(bg,(0,0))
    x=0
    for k in out:
        if k=='spr_potion_book_bg' or out[k].size[0]>220: continue
        pv.alpha_composite(out[k],(x,bg.size[1]+4)); x+=out[k].size[0]+6
    pv.save(sys.argv[2])
