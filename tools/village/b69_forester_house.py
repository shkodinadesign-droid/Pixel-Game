#!/usr/bin/env python3
# Партия 69 (12-28): избушка в Роще (rm_mystic_forest) — дом лесника.
#  - Роща: у двери избушки obj_forester_house_door (вход шагом вверх) + реплика Макс при первом приближении.
#  - rm_forester_house: копия rm_justin_house (мебель Джастина), без сундука и полки с котом; справа камин
#    obj_forester_fireplace, перед ним лесник obj_forester; кофейный столик вместо стола с Джастином.
#  - Лесник заговаривает сам при первом заходе: про опасный лес, готовность к бою, дарит снадобье подорожника.
#  - Графика лесника и камина — временная, рисуется кодом (tools/characters/forester_v1_art.py).
# Одноразовый. Запуск (GameMaker закрыт): python3 tools/village/b69_forester_house.py
import os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, '..', 'characters'))
import gm_res, gm_anim, forester_v1_art as art
P = os.path.abspath(os.path.join(HERE, '..', '..', 'max_farm_demo'))
SRC, NEW = 'rm_justin_house', 'rm_forester_house'
def rd(p): return open(os.path.join(P, p), encoding='utf-8', newline='').read()
def wr(p, s):
    os.makedirs(os.path.dirname(os.path.join(P, p)), exist_ok=True)
    open(os.path.join(P, p), 'w', encoding='utf-8', newline='').write(s)
def sub1(path, old, new):
    s = rd(path); assert s.count(old) == 1, (path, old[:60]); wr(path, s.replace(old, new))
assert not os.path.exists(f'{P}/rooms/{NEW}'), 'b69 уже применён'

# ---------- 1. спрайты ----------
gm_anim.sprite(P, 'spr_forester_idle', art.forester_frames(), (16, 47), (9, 40, 22, 47), 3)
gm_anim.sprite(P, 'spr_forester_fireplace', art.fireplace_frames(), (32, 111), (0, 98, 63, 111), 8)
por = art.forester_portrait()
gm_res.sprite(P, 'spr_forester_portrait', por, (0, 0), gm_res.opaque(por), folder=('characters', 'folders/Sprites/characters.yy'))

# ---------- 2. объекты ----------
gm_res.obj(P, 'obj_forester_fireplace', 'spr_forester_fireplace', 'obj_village_prop', {
    (0, 0, 'Create_0.gml'): '''// ===== КАМИН В ДОМЕ ЛЕСНИКА (CREATE) =====
// Маска — только низ очага (Макс подходит вплотную). Огонь — анимация спрайта (временная графика, b69).
event_inherited();
image_speed = 1;
'''})

gm_res.obj(P, 'obj_forester', 'spr_forester_idle', 'obj_solid', {
    (0, 0, 'Create_0.gml'): '''// ===== ЛЕСНИК У КАМИНА (CREATE) =====
// Дом лесника rm_forester_house (b69). При первом заходе заговаривает сам (forester_pages, scr_forest_episode):
// лес дальше опасен, будь готова к бою, дарит снадобье подорожника -> событие forester_gift.
// Спрайт временный (tools/characters/forester_v1_art.py) — заменить рисунком.
forest_episode_init();
depth = -bbox_bottom;
image_speed = 1;
near_player = false;
greet_wait  = 40;                        // пауза после входа, прежде чем лесник заговорит
''',
    (3, 0, 'Step_0.gml'): '''// ===== ЛЕСНИК (STEP) =====
near_player = false;
if (!instance_exists(obj_max)) exit;
near_player = point_distance(x, y, max_fx(), max_fy()) < 70;

if (global.control_locked || instance_exists(obj_ui_dialog_seq)) exit;

if (!global.forester_talk_done) {        // первый заход — заговаривает сам
    if (greet_wait > 0) { greet_wait -= 1; exit; }
    dialog_seq_start(forester_pages(), "forester_gift");
    exit;
}
if (near_player && keyboard_check_pressed(ord("E"))) {
    dialog_seq_start([forest_page("forester", ["Береги себя в лесу, Макс.", "Огонь тут горит всегда - заходи погреться."])], "");
}
''',
    (8, 0, 'Draw_0.gml'): '''// ===== ЛЕСНИК (DRAW) =====
draw_self();
if (near_player && global.forester_talk_done && !global.control_locked && !instance_exists(obj_ui_dialog_seq))
    draw_hint("[E] Поговорить", x, y - 50, true);
'''})

gm_res.obj(P, 'obj_forester_house_door', None, None, {
    (0, 0, 'Create_0.gml'): '''// ===== ДВЕРЬ ИЗБУШКИ В РОЩЕ -> ДОМ ЛЕСНИКА (CREATE) =====
// Избушка obj_mf_cabin (814,418; дверь на спрайте x 778..815, низ 418). Вход шагом вверх (scr_doors).
// При первом приближении Макс сама замечает избушку (global.forester_seen).
forest_episode_init();
door_init(774, 404, 820, 448, "up", rm_forester_house, 200, 423);
''',
    (3, 0, 'Step_0.gml'): '''// ===== ДВЕРЬ ИЗБУШКИ (STEP) =====
if (!global.forester_seen && instance_exists(obj_max) && !global.control_locked && !instance_exists(obj_ui_dialog_seq)
    && point_distance(797, 430, max_fx(), max_fy()) < 220) {
    global.forester_seen = true;
    dialog_seq_start([forest_page("max", ["Ой, избушка! И дым из трубы...", "Интересно, кто тут живёт?", "Думаю, стоит заглянуть."])], "");
    exit;
}
door_step();
'''}, solid=False)

gm_res.obj(P, 'obj_forester_house_exit', None, None, {
    (0, 0, 'Create_0.gml'): '''// ===== ВЫХОД ИЗ ДОМА ЛЕСНИКА — шагом вниз, в Рощу перед дверью избушки =====
door_init(150, 482, 300, 540, "down", rm_mystic_forest, 781, 404);
''',
    (3, 0, 'Step_0.gml'): 'door_step();\n'}, solid=False)
gm_res.add_to_yyp(P, ['spr_forester_portrait', 'obj_forester_fireplace', 'obj_forester', 'obj_forester_house_door', 'obj_forester_house_exit'])

# ---------- 3. комната дома лесника ----------
TPL = ('{"$GMRInstance":"v4","%%Name":"%s","colour":4294967295,"frozen":false,"hasCreationCode":false,"ignore":false,"imageIndex":0,"imageSpeed":1.0,'
       '"inheritCode":false,"inheritedItemId":null,"inheritItemSettings":false,"isDnd":false,"name":"%s","objectId":{"name":"%s","path":"objects/%s/%s.yy",},'
       '"properties":[],"resourceType":"GMRInstance","resourceVersion":"2.0","rotation":0.0,"scaleX":%.1f,"scaleY":1.0,"x":%.1f,"y":%.1f,},')
def inst(nm, o, x, y, sx=1.0): return TPL % (nm, nm, o, o, o, sx, x, y)

r = rd(f'rooms/{SRC}/{SRC}.yy').replace(SRC, NEW).replace('inst_JNH_', 'inst_FRH_')
DROP = ['inst_FRH_CHEST', 'inst_FRH_SHELFC', 'inst_FRH_MAGGIE', 'inst_FRH_EXIT']
out = []
for line in r.split('\n'):
    if any(f'"{n}"' in line for n in DROP): continue
    out.append(line)
r = '\n'.join(out)
assert all(f'"{n}"' not in r for n in DROP)
ADD = [('inst_FRH_TABLE', 'obj_coffee_table', 210, 314, 1.0),
       ('inst_FRH_FIRE', 'obj_forester_fireplace', 412, 244, 1.0),
       ('inst_FRH_FORESTER', 'obj_forester', 362, 266, 1.0),
       ('inst_FRH_EXIT', 'obj_forester_house_exit', 192, 512, 2.0)]
a = r.index('"%Name":"Instances"'); b = r.index('"instances":[', a) + len('"instances":[')
r = r[:b] + ''.join('\n        ' + inst(*t) for t in ADD) + r[b:]
b = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
r = r[:b] + ''.join(f'\n    {{"name":"{t[0]}","path":"rooms/{NEW}/{NEW}.yy",}},' for t in ADD) + r[b:]
wr(f'rooms/{NEW}/{NEW}.yy', r)
wr(f'rooms/{NEW}/RoomCreationCode.gml', '''// rm_forester_house — Creation Code
// Дом лесника в Роще (b69): мебель как у Джастина, камин, лесник.
if (instance_exists(obj_max) && variable_global_exists("spawn_x")) {
    obj_max.x = global.spawn_x;
    obj_max.y = global.spawn_y;
}
with (obj_soil) visible = false;
with (obj_crop) visible = false;
''')
y = rd('max_farm_demo.yyp')
for k in ['id', 'roomId']:
    s = f'    {{"{k}":{{"name":"{SRC}","path":"rooms/{SRC}/{SRC}.yy",}},}},'; assert s in y
    y = y.replace(s, s + '\n' + s.replace(SRC, NEW), 1)
wr('max_farm_demo.yyp', y)

# ---------- 4. дверь в Роще ----------
MR = 'rooms/rm_mystic_forest/rm_mystic_forest.yy'; r = rd(MR); assert 'inst_B69_' not in r
a = r.index('"%Name":"Logic"'); b = r.index('"instances":[', a) + len('"instances":[')
r = r[:b] + '\n        ' + inst('inst_B69_DOOR', 'obj_forester_house_door', 774, 404) + r[b:]
b = r.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
r = r[:b] + '\n    {"name":"inst_B69_DOOR","path":"rooms/rm_mystic_forest/rm_mystic_forest.yy",},' + r[b:]
wr(MR, r)

# ---------- 5. код: имя, портрет, флаги, событие, списки комнат ----------
FE = 'scripts/scr_forest_episode/scr_forest_episode.gml'
sub1(FE, '''    trial3_init();                                         // третье испытание''',
'''    // Дом лесника в Роще (b69): Макс заметила избушку / лесник рассказал о лесе и дал снадобье
    if (!variable_global_exists("forester_seen"))         global.forester_seen         = false;
    if (!variable_global_exists("forester_talk_done"))    global.forester_talk_done    = false;
    trial3_init();                                         // третье испытание''')
sub1(FE, '''        case "shish":    _name = "Шиш:";          break;   // зелёный гоблин с ушами-листьями (obj_enemy_shish, бой в мире)''',
'''        case "shish":    _name = "Шиш:";          break;   // зелёный гоблин с ушами-листьями (obj_enemy_shish, бой в мире)
        case "forester": _name = "Лесник:";       break;   // лесник в избушке в Роще (obj_forester, b69)''')
sub1(FE, '''    if (room == rm_mystic_forest || room == rm_magic_path) return "mystic";''',
'''    if (room == rm_mystic_forest || room == rm_magic_path || room == rm_forester_house) return "mystic";''')
sub1(FE, '''        default:
            ch2_on_event(_event);''',
'''        // --- Дом лесника (b69): подарок перед лесом с боями ---
        case "forester_gift":
            global.forester_talk_done = true;
            inventory_add("plantain_balm", 1);
            audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.6);
            break;
        default:
            ch2_on_event(_event);''')
s = rd(FE)
s += '''
/// @func forester_pages()
/// @desc Первый разговор с лесником у камина (obj_forester, b69) -> событие forester_gift
function forester_pages() {
    return [
        forest_page("forester", ["А, гостья! Заходи, не стесняйся.", "Погрейся у огня."]),
        forest_page("max",      ["Здравствуйте! Я Макс.", "Увидела ваш домик и решила заглянуть."]),
        forest_page("forester", ["А я здешний лесник.", "Много лет хожу по этим лесам -", "и по тем, что дальше, тоже."]),
        forest_page("forester", ["Скажу тебе честно: дальше небезопасно.", "Там живут те, кто гостей не любит."]),
        forest_page("forester", ["Если пойдёшь туда - будь готова к сражению.", "Меч держи под рукой и не теряй голову."]),
        forest_page("forester", ["Вот, возьми в дорогу.", "Снадобье из подорожника - сам варил.", "Выпьешь - и силы вернутся."]),
        forest_page("max",      ["Спасибо вам большое!", "Я буду осторожна."]),
        forest_page("forester", ["Ступай. И возвращайся целой."])
    ];
}
'''
wr(FE, s)
sub1('objects/obj_ui_dialog_seq/Draw_64.gml', '''    case "shish":    _spr = spr_shish_portrait;     break;   // Шиш -> spr_shish_face (12-21)''',
'''    case "shish":    _spr = spr_shish_portrait;     break;   // Шиш -> spr_shish_face (12-21)
    case "forester": _spr = spr_forester_portrait;  break;   // лесник — временный портрет (b69)''')
sub1('objects/obj_ui_hp/Draw_64.gml', '|| room == rm_justin_house || room == rm_secret_room\n', '|| room == rm_justin_house || room == rm_secret_room || room == rm_forester_house\n')
sub1('objects/obj_ambience/Step_0.gml', '|| room == rm_justin_house || room == rm_secret_room);', '|| room == rm_justin_house || room == rm_secret_room || room == rm_forester_house);')
print('b69: дом лесника создан')
