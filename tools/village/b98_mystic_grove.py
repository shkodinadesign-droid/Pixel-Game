# b98: утверждённое оформление Рощи (rm_mystic_forest) и мирный квест «Лунная тропа» (art_incoming/mystic_forest, 12-29).
# - 42 спрайта spr_mfqwood_* с origin из placement.json (предметы — середина нижнего ряда, слои — (0,0), ореолы — (128,128));
# - obj_mfqwood_decor (Logic, (0,0)): 7 слоёв + 172 места obj_mz_deco, Draw — тени Макс и ежей, Draw End — свет;
#   obj_mystic_forest/Draw_73: в Роще с новым декором — только светлячки (без второго сумрака);
# - квест: scr_mfqwood_quest + obj_mfqwood_quest (Logic, после декора), этап global.mfqwood_stage 0..4;
#   имена и портреты Фитиля и Лунки, обработка окончания диалогов, задание в дневнике (с картинкой ключа/листка),
#   рецепт «Лунная булочка» (x2) в пекарне и дневнике, предмет moon_bun (как яблочная булочка), без приправ.
# - окно портрета: масштаб по большей стороне, картинка по центру (вытянутая Лунка помещается целиком).
# python3 b98_mystic_grove.py <project> <art_incoming/mystic_forest>
import sys, os, re, json, uuid, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
ROOM = f'{P}/rooms/rm_mystic_forest/rm_mystic_forest.yy'
pl = json.load(open(f'{A}/placement.json'))

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
for name, a in pl['assets'].items():
    if not a.get('import'): continue
    im = Image.open(f'{A}/{a["file"]}').convert('RGBA'); b = im.getbbox() or (0, 0, im.width, im.height)
    gm_anim.sprite(P, name, [frames_of(im)], tuple(a['origin']), (b[0], b[1], b[2] - 1, b[3] - 1), 1, ('Sprites', 'folders/Sprites.yy'))

for n in ('obj_mfqwood_decor', 'obj_mfqwood_quest'):
    if os.path.exists(f'{P}/objects/{n}'): shutil.rmtree(f'{P}/objects/{n}')
G = f'{A}/gml'
gm_res.obj(P, 'obj_mfqwood_decor', None, None, {(0, 0, 'Create_0.gml'): open(f'{G}/obj_mfqwood_decor_Create_0.gml').read(),
                                                (8, 0, 'Draw_0.gml'): open(f'{G}/obj_mfqwood_decor_Draw_0.gml').read(),
                                                (8, 73, 'Draw_73.gml'): open(f'{G}/obj_mfqwood_decor_Draw_73.gml').read()}, solid=False)
gm_res.obj(P, 'obj_mfqwood_quest', None, None, {(0, 0, 'Create_0.gml'): open(f'{G}/quest/obj_mfqwood_quest_Create_0.gml').read(),
                                                (3, 2, 'Step_2.gml'): open(f'{G}/quest/obj_mfqwood_quest_Step_2.gml').read(),
                                                (8, 0, 'Draw_0.gml'): open(f'{G}/quest/obj_mfqwood_quest_Draw_0.gml').read()}, solid=False)
gm_res.add_to_yyp(P, ['obj_mfqwood_decor', 'obj_mfqwood_quest'])

# script scr_mfqwood_quest
sd = f'{P}/scripts/scr_mfqwood_quest'; os.makedirs(sd, exist_ok=True)
open(f'{sd}/scr_mfqwood_quest.yy', 'w').write(open(f'{P}/scripts/scr_mazagor/scr_mazagor.yy').read().replace('scr_mazagor', 'scr_mfqwood_quest'))
open(f'{sd}/scr_mfqwood_quest.gml', 'w').write('// ===== РОЩА: КВЕСТ «ЛУННАЯ ТРОПА» (Фитиль и Лунка), b98 =====\n' + open(f'{G}/quest/scr_mfqwood_quest.gml').read())
yp = f'{P}/max_farm_demo.yyp'; y = open(yp).read()
if 'scripts/scr_mfqwood_quest/' not in y:
    a = '    {"id":{"name":"scr_mazagor","path":"scripts/scr_mazagor/scr_mazagor.yy",},},'
    assert y.count(a) == 1; open(yp, 'w').write(y.replace(a, a + '\n' + a.replace('scr_mazagor', 'scr_mfqwood_quest')))

# комната: два экземпляра на Logic, в конец порядка создания (сначала декор, затем квест)
s = open(ROOM).read()
T = '{{"$GMRInstance":"v4","%Name":"{i}","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"{i}","objectId":{{"name":"{o}","path":"objects/{o}/{o}.yy",}},"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":1.0,"scaleY":1.0,"x":0.0,"y":0.0,}},'
for o, tag in (('obj_mfqwood_decor', 'MFW98D'), ('obj_mfqwood_quest', 'MFW98Q')):
    if f'objects/{o}/{o}.yy' in s: continue
    iid = f'inst_{tag}_' + uuid.uuid4().hex[:5].upper()
    li = s.index('"%Name":"Logic"'); ls = s.rfind('{"$GMRInstanceLayer"', 0, li)
    ii = s.index('"instances":[', ls) + len('"instances":[')
    s = s[:ii] + '\n        ' + T.format(i=iid, o=o) + s[ii:]
    co = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
    ce = co + re.search(r'\n[ \t]*\],', s[co:]).start()
    s = s[:ce] + f'\n    {{"name":"{iid}","path":"rooms/rm_mystic_forest/rm_mystic_forest.yy",}},' + s[ce:]
open(ROOM, 'w').write(s)

def code(path, old, new, count=1):
    p = f'{P}/{path}'; t = open(p).read()
    if new in t: return
    assert t.count(old) == count, (path, old[:70], t.count(old)); open(p, 'w').write(t.replace(old, new, 1))

# свет Рощи: вставка в начало Draw End obj_mystic_forest
dp = f'{P}/objects/obj_mystic_forest/Draw_73.gml'; d = open(dp).read()
if 'obj_mfqwood_decor' not in d:
    open(dp, 'w').write('// b98: в Роще свет и сумрак рисует obj_mfqwood_decor — здесь только живые светлячки\n' + open(f'{G}/obj_mystic_forest_Draw_73_prefix.gml').read().rstrip('\n') + '\n\n' + d)

# имена, портреты, окончание диалогов, инициализация
FE = 'scripts/scr_forest_episode/scr_forest_episode.gml'
code(FE, '        case "owl":      _name = "Сова:";         break;   // сова на пне в Предлесье (obj_feq_owl, b96)\n',
         '        case "owl":      _name = "Сова:";         break;   // сова на пне в Предлесье (obj_feq_owl, b96)\n'
         '        case "mfqwood_moth":  _name = "Фитиль:"; break;   // мотылёк в Роще (квест «Лунная тропа», b98)\n'
         '        case "mfqwood_otter": _name = "Лунка:";  break;   // выдра у озера Рощи (b98)\n')
code(FE, 'function forest_on_dialog_finished(_event) {\n    forest_episode_init();\n    switch (_event) {\n',
         'function forest_on_dialog_finished(_event) {\n    forest_episode_init();\n    switch (_event) {\n'
         '        // --- Роща: квест «Лунная тропа» (scr_mfqwood_quest, b98) ---\n'
         '        case "mfqwood_moth_done":\n        case "mfqwood_otter_done":\n        case "mfqwood_lake_done":\n        case "mfqwood_stump_done":\n'
         '            mfqwood_finish(_event);\n            break;\n')
code(FE, 'function forest_episode_init() {\n',
         'function forest_episode_init() {\n    mfqwood_init();                                         // b98: этап «Лунной тропы» (0 в новой игре)\n')
code('objects/obj_ui_dialog_seq/Draw_64.gml', '    case "owl":      _spr = spr_feq_owl_bird;       break;   // сова Предлесья (b96)\n',
     '    case "owl":      _spr = spr_feq_owl_bird;       break;   // сова Предлесья (b96)\n'
     '    case "mfqwood_moth":  _spr = spr_mfqwood_moth;  break;   // Фитиль (b98)\n'
     '    case "mfqwood_otter": _spr = spr_mfqwood_otter; break;   // Лунка (b98)\n')
# окно портрета: масштаб по большей стороне, по центру
DB = 'scripts/scr_dialog_draw_bg/scr_dialog_draw_bg.gml'
code(DB, '    var _sw = sprite_get_width(_sprite);\n',
         '    var _sw = max(sprite_get_width(_sprite), sprite_get_height(_sprite));   // b98: вытянутые картинки — по большей стороне\n')
code(DB, '    draw_sprite_ext(_sprite, _frame, _px1 + _pad + sprite_get_xoffset(_sprite) * _sc, _py1 + _pad + sprite_get_yoffset(_sprite) * _sc,\n',
         '    var _cx0 = round((_sw - sprite_get_width(_sprite)) * _sc / 2), _cy0 = round((_sw - sprite_get_height(_sprite)) * _sc / 2);   // по центру плашки\n'
         '    draw_sprite_ext(_sprite, _frame, _px1 + _pad + _cx0 + sprite_get_xoffset(_sprite) * _sc, _py1 + _pad + _cy0 + sprite_get_yoffset(_sprite) * _sc,\n')

# дневник: задание (с этапа 1) и картинка в карточке
code('scripts/scr_diary_quests/scr_diary_quests.gml', '    return _list;\n',
     '    // --- Роща: «Лунная тропа» (Фитиль и Лунка, b98) — с этапа 1, описание только текущей цели ---\n'
     '    mfqwood_init();\n'
     '    if (global.mfqwood_stage >= 1) {\n'
     '        var _mq = ["", "Найти Лунку у озера.", "Лунка дала ключ. Осмотреть отражение в озере с южного берега.",\n'
     '                   "В отражении домик с окошком-месяцем. Найти пень на востоке Рощи.",\n'
     '                   "Ключ подошёл. В пне лежала записка бабушки Сони — рецепт «Лунная булочка» теперь в пекарне."];\n'
     '        array_push(_list, {\n'
     '            id: "mfqwood_moon_path",\n'
     '            text: "Лунная тропа",\n'
     '            desc: "Фитиль потерял огонёк в воде.\\n\\n" + _mq[global.mfqwood_stage],\n'
     '            done: global.mfqwood_stage >= 4,\n'
     '            category: "side",\n'
     '            icon: (global.mfqwood_stage >= 4) ? spr_mfqwood_recipe : (mfqwood_has_key() ? spr_mfqwood_key : -1)\n'
     '        });\n'
     '    }\n'
     '    return _list;\n')
code('objects/obj_diary/Draw_64.gml',
     '            text_draw_ext(_sh_tx, _sh_ty, _sel_q.text, -1, _sh_tw);\n',
     '            text_draw_ext(_sh_tx, _sh_ty, _sel_q.text, -1, _sh_tw);\n'
     '            if (variable_struct_exists(_sel_q, "icon") && sprite_exists(_sel_q.icon))   // b98: ключ / листок задания\n'
     '                draw_sprite(_sel_q.icon, 0, _sh_tx + _sh_tw - 32, _sh_ty - 6);\n')

# рецепт «Лунная булочка»
RC = 'scripts/scr_recipes/scr_recipes.gml'
code(RC, '        result: { item: ITEM_PUDDING, amount: 1 }\n    };\n    array_push(global.recipes, _r8);\n}\n',
         '        result: { item: ITEM_PUDDING, amount: 1 }\n    };\n    array_push(global.recipes, _r8);\n\n'
         '    // Лунная булочка — записка Сони в пне Рощи (квест «Лунная тропа», b98): по 1 ед., выход 2 булочки\n'
         '    array_push(global.recipes, {\n'
         '        id: "moon_bun", name: "Лунная булочка", unlock: "mfqwood_recipe",\n'
         '        ingredients: [\n'
         '            { item: "flour", amount: 1 }, { item: "milk", amount: 1 },\n'
         '            { item: "yeast", amount: 1 }, { item: "honey", amount: 1 }\n'
         '        ],\n'
         '        result: { item: "moon_bun", amount: 2 }\n'
         '    });\n}\n')
code(RC, 'function recipe_can_craft(idx) {\n    var _r = global.recipes[idx];\n',
         'function recipe_can_craft(idx) {\n    var _r = global.recipes[idx];\n'
         '    if (_r.id == "moon_bun") { mfqwood_init(); if (global.mfqwood_stage < 4) return false; }   // b98: до записки Сони закрыт\n')
code(RC, '        case "apple_bun":     return spr_dish_apple_bun;\n',
         '        case "apple_bun":     return spr_dish_apple_bun;\n        case "moon_bun":      return spr_mfqwood_bun;       // b98\n')
ST = 'scripts/scr_storage/scr_storage.gml'
code(ST, '    ds_map_add(global.item_database, "pear_bun", {\n',
         '    ds_map_add(global.item_database, "moon_bun", {          // b98: Лунная булочка (цена — как у яблочной, до балансировки)\n'
         '        name: "Лунная булочка",\n        category: "baked",\n        sell_price: 10,\n        grow_days: 0,\n        icon: spr_mfqwood_bun\n    });\n'
         '    ds_map_add(global.item_database, "pear_bun", {\n')
code(ST, '        case "apple_bun":          _spr = spr_apple_bun_icon;     break;\n',
         '        case "apple_bun":          _spr = spr_apple_bun_icon;     break;\n        case "moon_bun":           _spr = spr_mfqwood_bun;        break;   // b98\n')
C2 = 'scripts/scr_chapter2/scr_chapter2.gml'
code(C2, '        case "apple_bun":     return 15;\n', '        case "apple_bun":     return 15;\n        case "moon_bun":      return 15;   // b98: как яблочная булочка\n')
code(C2, '#macro CH2_FOODS ["pizza", "potato_pie", "carrot_pie", "carrot_muffin", "pudding", "apple_bun", "pear_bun", "apple_jam", "pear_jam"]',
         '#macro CH2_FOODS ["pizza", "potato_pie", "carrot_pie", "carrot_muffin", "pudding", "apple_bun", "pear_bun", "apple_jam", "pear_jam", "moon_bun"]')
code('scripts/scr_diary_recipes/scr_diary_recipes.gml',
     '                {item: "pepperoni", icon: spr_pepperoni_icon, name: "Колбаса", color: make_color_rgb(190,80,50)},\n            ]\n        },\n    ];\n}\n',
     '                {item: "pepperoni", icon: spr_pepperoni_icon, name: "Колбаса", color: make_color_rgb(190,80,50)},\n            ]\n        },\n'
     '        {\n            id: "moon_bun",\n            name: "Лунная булочка",\n            category: "baking",\n'
     '            icon: spr_mfqwood_bun,\n            image: spr_mfqwood_bun,\n'
     '            unlocked: _moon_unlocked,           // записка Сони в пне Рощи (b98)\n'
     '            ingredients: [\n'
     '                {item: "flour", icon: spr_flour_icon, name: "Мука",   color: make_color_rgb(235,225,205)},\n'
     '                {item: "milk",  icon: spr_milk_icon,  name: "Молоко", color: make_color_rgb(220,235,255)},\n'
     '                {item: "yeast", icon: spr_yeast_icon, name: "Дрожжи", color: make_color_rgb(160,110,55)},\n'
     '                {item: "honey", icon: spr_honey_icon, name: "Мёд",    color: make_color_rgb(235,170,50)},\n'
     '            ]\n        },\n    ];\n}\n')
code('scripts/scr_diary_recipes/scr_diary_recipes.gml',
     '    var _pizza_unlocked  = variable_global_exists("toby_order_taken") && global.toby_order_taken;\n',
     '    var _pizza_unlocked  = variable_global_exists("toby_order_taken") && global.toby_order_taken;\n'
     '    mfqwood_init(); var _moon_unlocked = global.mfqwood_recipe;   // b98\n')

# пекарня
code('objects/obj_ui_bakery/Create_0.gml', '// Строим список доступных рецептов (с учётом unlock-флагов)\n',
     'mfqwood_init();   // b98: global.mfqwood_recipe — флаг рецепта «Лунная булочка»\n// Строим список доступных рецептов (с учётом unlock-флагов)\n')
code('objects/obj_ui_bakery/Create_0.gml', '    return (food_heal(_r.result.item) > 0) && (array_length(spices_owned()) > 0 || spice_in != "");\n',
     '    if (_r.result.amount > 1) return false;              // b98: партия из нескольких (Лунные булочки x2) — без приправы\n'
     '    return (food_heal(_r.result.item) > 0) && (array_length(spices_owned()) > 0 || spice_in != "");\n')
code('objects/obj_ui_bakery/Step_0.gml', 'if (_craft_idx >= 0 && recipe_craft(_craft_idx) && spice_in != "" && inventory_get_amount(spice_in) > 0) {',
     'if (_craft_idx >= 0 && recipe_craft(_craft_idx) && spice_in != "" && _r_done.result.amount == 1 && inventory_get_amount(spice_in) > 0) {')
code('objects/obj_ui_bakery/Step_0.gml', 'if (_r_done.id == "carrot_muffin" || _r_done.id == "apple_bun" || _r_done.id == "pear_bun") {',
     'if (_r_done.id == "carrot_muffin" || _r_done.id == "apple_bun" || _r_done.id == "pear_bun" || _r_done.id == "moon_bun") {')
code('objects/obj_ui_bakery/Step_0.gml', '            if (_r_done.id == "pear_bun")  _dlg.line1 = "Булочки с грушей готовы!";\n',
     '            if (_r_done.id == "pear_bun")  _dlg.line1 = "Булочки с грушей готовы!";\n'
     '            if (_r_done.id == "moon_bun")  _dlg.line1 = "Лунные булочки готовы! Целых две.";   // b98\n')
code('objects/obj_ui_bakery/Draw_64.gml', '    text_draw(frame_cx, frame_y0 + 38, "+ " + _res_name);\n',
     '    text_draw(frame_cx, frame_y0 + 38, "+ " + _res_name + ((_r.result.amount > 1) ? " ×" + string(_r.result.amount) : ""));   // b98: x2\n')
code('objects/obj_ui_bakery/Draw_64.gml', 'ui_font_fit(_r.name, 200);   // шрифт по ширине таблички\n',
     'var _r_title = _r.name + ((_r.result.amount > 1) ? " ×" + string(_r.result.amount) : "");   // b98: выход партии (Лунные булочки x2)\n'
     'ui_font_fit(_r_title, 200);   // шрифт по ширине таблички\n')
code('objects/obj_ui_bakery/Draw_64.gml', 'text_draw(name_x + sprite_get_width(spr_cook_name_plaque) / 2, nav_y + nav_h / 2, _r.name);',
     'text_draw(name_x + sprite_get_width(spr_cook_name_plaque) / 2, nav_y + nav_h / 2, _r_title);')
code(DB, '    var _fonts = [fnt_dialog_ru_bold, fnt_dialog, fnt_ui];\n    for (var i = 0; i < array_length(_fonts); i++) {\n        draw_set_font(_fonts[i]);\n',
         '    var _fonts = [fnt_dialog_ru_bold, fnt_dialog, fnt_ui];\n'
         '    // b98: в жирном шрифте нет «ё» и «×», в fnt_dialog нет «ё» — такие строки пишем шрифтом, где знаки есть\n'
         '    var _yo = string_pos("ё", _text) > 0 || string_pos("Ё", _text) > 0, _mul = string_pos("×", _text) > 0;\n'
         '    for (var i = 0; i < array_length(_fonts); i++) {\n'
         '        if ((_fonts[i] == fnt_dialog_ru_bold && (_yo || _mul)) || (_fonts[i] == fnt_dialog && _yo)) continue;\n'
         '        draw_set_font(_fonts[i]);\n')
print('b98 ok')
