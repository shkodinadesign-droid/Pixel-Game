# b86: ежонок ходит в лес за грибами; домик из набора изобретателя (12-29).
# Расписание на ферме: утром до обеда гуляет по двору, в 13:00 убегает в лес, в 17:00 возвращается и приносит грибы,
# вечером сворачивается клубочком и спит. Без домика — 1 лесной гриб в день, в домике — 3. Грибы лежат у дома ежонка
# (у крыльца / в загоне), копятся максимум за 3 дня. Домик — набор «Домик и загон» у изобретателя (цена KIT_PEN_PRICE):
# у ежонка в меню «Поселить в домик» — домик встаёт на проверенное место у колодца (x0.75), ежонок спит на сене.
# python3 b86_hedgehog_house.py <project> <art_incoming/workshop>
import sys, os, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res, pxscale
from PIL import Image

P, A = sys.argv[1], sys.argv[2]
PEN_X, PEN_Y, PS = 650, 574, 0.75                        # загон: левый верх в rm_farm, масштаб
FRONT_Y = 96                                             # строки ниже — передняя изгородь с калиткой (рисуется перед Макс)

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
def spr(name, ims, origin=(0, 0)):
    W, H = ims[0].size; b = ims[0].getbbox() or (0, 0, W, H)
    gm_anim.sprite(P, name, [frames_of(i) for i in ims], origin, (b[0], b[1], b[2] - 1, b[3] - 1), 1, ('Sprites', 'folders/Sprites.yy'))

pen = pxscale.scale(Image.open(f'{A}/goods/spr_kit_pen.png').convert('RGBA'), PS)
back = pen.copy(); front = pen.copy()
for y in range(pen.height):
    for x in range(pen.width):
        if y >= FRONT_Y: back.putpixel((x, y), (0, 0, 0, 0))
        else: front.putpixel((x, y), (0, 0, 0, 0))
spr('spr_hh_pen_back', [back]); spr('spr_hh_pen_front', [front])
spr('spr_kit_pen_case_icon', [Image.open(f'{A}/goods/spr_kit_pen_case_icon.png').convert('RGBA')])
y_ = open(f'{P}/sprites/spr_forest_mushroom_brown/spr_forest_mushroom_brown.yy').read()
fid = re.findall(r'"\$GMSpriteFrame":"[^"]*","%Name":"([^"]+)"', y_)[0]
mu = Image.open(f'{P}/sprites/spr_forest_mushroom_brown/{fid}.png').convert('RGBA'); mu = mu.crop(mu.getbbox())
ic = Image.new('RGBA', (32, 32), (0, 0, 0, 0)); ic.alpha_composite(mu, ((32 - mu.width) // 2, (32 - mu.height) // 2))
spr('spr_forest_mushroom_icon', [ic])
print('pen', pen.size)

def code(path, old, new, n=1):
    p = f'{P}/{path}'; t = open(p).read()
    if new in t: return
    assert t.count(old) == n, (path, old[:70], t.count(old)); open(p, 'w').write(t.replace(old, new))

# ---------- предметы ----------
code('scripts/scr_storage/scr_storage.gml',
     '    ds_map_add(global.item_database, "glow_mushroom",',
     '    ds_map_add(global.item_database, "forest_mushroom", { name: "Лесной гриб",       category: "other", sell_price: 6,  grow_days: 0, icon: spr_forest_mushroom_icon });   // приносит ежонок (b86)\n'
     '    ds_map_add(global.item_database, "kit_pen",       { name: "Домик и загон",        category: "other", sell_price: 0,  grow_days: 0, icon: spr_kit_pen_case_icon });       // набор изобретателя (b86)\n'
     '    ds_map_add(global.item_database, "glow_mushroom",')
code('scripts/scr_storage/scr_storage.gml',
     '        case "glow_mushroom":      _spr = spr_opt("spr_glow_mushroom_icon"); break;\n',
     '        case "glow_mushroom":      _spr = spr_opt("spr_glow_mushroom_icon"); break;\n'
     '        case "forest_mushroom":    _spr = spr_forest_mushroom_icon;          break;   // приносит ежонок (b86)\n'
     '        case "kit_pen":            _spr = spr_kit_pen_case_icon;             break;   // набор «Домик и загон» (b86)\n')
# ---------- магазин изобретателя ----------
code('scripts/scr_chapter2/scr_chapter2.gml', '#macro SPRINKLER_PRICE      35    // «Дождик номер один», монет\n',
     '#macro SPRINKLER_PRICE      35    // «Дождик номер один», монет\n#macro KIT_PEN_PRICE        120   // набор «Домик и загон» (b86, цена предварительная)\n')
code('scripts/scr_chapter2/scr_chapter2.gml',
     '    return [{ id: "sprinkler", spr: spr_sprinkler_icon, col: make_color_rgb(176,120,56), name: "Дождик номер один", price: SPRINKLER_PRICE }];',
     '    var _s = [{ id: "sprinkler", spr: spr_sprinkler_icon, col: make_color_rgb(176,120,56), name: "Дождик номер один", price: SPRINKLER_PRICE }];\n'
     '    hhp_init();                                       // домик ежонка: один на ферму — пока не поставлен и не лежит в сумке (b86)\n'
     '    if (!global.hhp.house_built && inventory_get_amount("kit_pen") == 0)\n'
     '        array_push(_s, { id: "kit_pen", spr: spr_kit_pen_case_icon, col: make_color_rgb(150,90,50), name: "Домик и загон", price: KIT_PEN_PRICE });\n'
     '    return _s;')

# ---------- состояние, расписание, события ----------
S = 'scripts/scr_hedgehog_pet/scr_hedgehog_pet.gml'
code(S, '#macro HH_SLEEP_HOUR   20      // с этого часа ёжик спит в тёплом уголке (до утра)\n',
     '#macro HH_SLEEP_HOUR   20      // с этого часа ёжик спит в тёплом уголке (до утра)\n'
     '#macro HH_TRIP_OUT     13      // после обеда убегает в лес за грибами (b86)\n'
     '#macro HH_TRIP_BACK    17      // в 17:00 возвращается с грибами\n'
     '#macro HH_GIFT_SMALL   1       // грибов за поход без домика\n'
     '#macro HH_GIFT_HOUSE   3       // в домике\n'
     '#macro HH_STASH_DAYS   3       // грибы у дома копятся максимум за столько дней\n'
     f'#macro HH_PEN_X        {PEN_X}     // домик с загоном (spr_hh_pen_*), левый верх в rm_farm — место проверено у колодца\n'
     f'#macro HH_PEN_Y        {PEN_Y}\n')
code(S, 'bed_state: "empty", bed_day_start: -1, bed_day_ready: -1 };',
     'bed_state: "empty", bed_day_start: -1, bed_day_ready: -1,\n                house_built: false, trip_day: -1, trip_done: true, stash: 0 };   // b86: домик, поход в лес, грибы у дома')
code(S, '''function hh_sleep_time()  { var _h = hh_hour(); return _h >= HH_SLEEP_HOUR || _h < 6; }''',
'''function hh_sleep_time()  { var _h = hh_hour(); return _h >= HH_SLEEP_HOUR || _h < 6; }
function hh_gift()        { hhp_init(); return global.hhp.house_built ? HH_GIFT_HOUSE : HH_GIFT_SMALL; }
/// Поход в лес завершился (17:00 или уже новый день) — грибы у дома. Считается лениво, где бы ни была Макс.
function hh_trip_update() {
    hhp_init();
    if (!hh_homed() || global.hhp.trip_done || global.hhp.trip_day < 0) return;
    if (battle_day() > global.hhp.trip_day || hh_hour() >= HH_TRIP_BACK) {
        global.hhp.trip_done = true;
        global.hhp.stash = min(global.hhp.stash + hh_gift(), hh_gift() * HH_STASH_DAYS);
    }
}
/// Ежонок сейчас в лесу (13:00-17:00 сегодняшнего похода)
function hh_away() {
    hhp_init(); hh_trip_update();
    return hh_homed() && !global.hhp.trip_done && global.hhp.trip_day == battle_day() && hh_hour() >= HH_TRIP_OUT;
}
/// Где лежат принесённые грибы: в загоне у калитки / у крыльца
function hh_stash_x() { return global.hhp.house_built ? HH_PEN_X + 50 : MZ_FRIEND_FARM_X; }        // у крыльца — ниже, чтобы E не перехватывал почтовый ящик (радиус 48)
function hh_stash_y() { return global.hhp.house_built ? HH_PEN_Y + 118 : MZ_FRIEND_FARM_Y + 18; }''')
code(S, '''function hhp_new_day() {
    hhp_init();''', '''function hhp_new_day() {
    hhp_init();
    hh_trip_update();                                            // вчерашний поход — грибы у дома
    if (hh_homed()) { global.hhp.trip_day = battle_day(); global.hhp.trip_done = false; }   // сегодня — снова в лес после обеда''')
code(S, '''        case "hh_talk":''', '''        case "hh_house_build":                                       // поселить ежонка в домик (набор изобретателя)
            if (global.hhp.house_built || inventory_get_amount("kit_pen") < 1) break;
            inventory_remove("kit_pen", 1);
            global.hhp.house_built = true;
            hh_room_start();                                         // загон и место для грибов — сразу
            with (obj_hh_stash) { x = hh_stash_x(); y = hh_stash_y(); }
            with (obj_mz_friend) if (farm) { fstate = "idle"; farm_go(N_PEN, 1.2, "idle"); }
            audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.3);
            dialog_seq_start([
                forest_page("hedgehog", ["Это мне?! Крыша, сено и калитка!"], 3),
                forest_page("max",      ["Твой собственный домик. Нравится?"], 1),
                forest_page("hedgehog", ["Очень! Теперь буду приносить из леса", "больше грибов. Фыр!"], 3)
            ], "");
            break;
        case "hh_take_mushrooms":                                    // забрать грибы у дома ежонка
            hh_trip_update();
            if (global.hhp.stash <= 0) break;
            var _n = global.hhp.stash; global.hhp.stash = 0;         // одна транзакция — повторное E ничего не даст
            inventory_add("forest_mushroom", _n);
            audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.5);
            dialog_seq_start([mz_note("", ["Лесной гриб +" + string(_n)])], "");
            break;
        case "hh_talk":''')
code(S, '''    if (global.hhp.bed_made && !instance_exists(obj_mycelium)) instance_create_depth(HH_BED_X, HH_BED_Y, -HH_BED_Y + 24, obj_mycelium);
}''', '''    if (global.hhp.bed_made && !instance_exists(obj_mycelium)) instance_create_depth(HH_BED_X, HH_BED_Y, -HH_BED_Y + 24, obj_mycelium);
    if (global.hhp.house_built && !instance_exists(obj_hh_pen)) instance_create_depth(HH_PEN_X, HH_PEN_Y, 0, obj_hh_pen);   // b86
    if (hh_homed() && !instance_exists(obj_hh_stash)) instance_create_depth(hh_stash_x(), hh_stash_y(), 0, obj_hh_stash);
}''')
code(S, '''    var _l = [
        ["Тут у крыльца тепло-тепло. Фыр!"],''', '''    if (hh_hour() < HH_TRIP_OUT) return [forest_page("hedgehog", ["После обеда побегу в лес за грибами.", "К пяти вернусь! Фыр!"], 3)];
    var _l = [
        ["Тут у крыльца тепло-тепло. Фыр!"],''')

# ---------- ежонок на ферме: маршрут до леса и домика, расписание ----------
F = 'objects/obj_mz_friend'
code(f'{F}/Create_0.gml', '''NODES = [[MZ_FRIEND_FARM_X, MZ_FRIEND_FARM_Y], [548, 266], [612, 262], [440, 274], [368, 276], [284, 272], [280, 206], [342, 198]];
EDGES = [[1, 3], [0, 2], [1], [0, 4], [3, 5], [4, 6], [5, 7], [6]];
N_HOME = 0; N_BED = 7;''', '''// b86: дорожка вниз мимо колодца к краю фермы (в лес) и к домику с загоном (сено — 14)
NODES = [[MZ_FRIEND_FARM_X, MZ_FRIEND_FARM_Y], [548, 266], [612, 262], [440, 274], [368, 276], [284, 272], [280, 206], [342, 198],
         [462, 400], [540, 520], [560, 640], [566, 716], [HH_PEN_X + 83, 716], [HH_PEN_X + 83, HH_PEN_Y + 116], [HH_PEN_X + 68, HH_PEN_Y + 74]];
EDGES = [[1, 3], [0, 2], [1], [0, 4, 8], [3, 5], [4, 6], [5, 7], [6],
         [3, 9], [8, 10], [9, 11], [10, 12], [11, 13], [12, 14], [13]];
N_BED = 7; N_EDGE = 11; N_PEN = 14;
home_node = function() { return global.hhp.house_built ? N_PEN : 0; };
N_HOME = home_node();
carry = false;                                            // несёт грибы из леса''')
code(f'{F}/Create_0.gml', '''if (farm) {                                                   // безопасное восстановление при входе в комнату
    if (hh_sleep_time()) node = N_HOME;
    else node = choose(0, 1, 2, 3, 6, 7);
    x = NODES[node][0]; y = NODES[node][1];
    fstate = hh_sleep_time() ? "sleep" : "idle";''', '''if (farm) {                                                   // безопасное восстановление при входе в комнату
    if (hh_sleep_time()) node = N_HOME;
    else node = global.hhp.house_built ? choose(0, 3, 8, 9, 13, 14) : choose(0, 1, 2, 3, 6, 7);
    x = NODES[node][0]; y = NODES[node][1];
    fstate = hh_sleep_time() ? "sleep" : "idle";
    if (hh_away()) { node = N_EDGE; x = NODES[node][0]; y = NODES[node][1]; fstate = "gone"; }   // в лесу''')
code(f'{F}/Step_0.gml', '''// ---------- на ферме: живёт во дворе ----------
var _bed = global.hhp.bed_state;''', '''// ---------- на ферме: живёт во дворе ----------
var _bed = global.hhp.bed_state;
N_HOME = home_node();
// b86: после обеда — в лес за грибами (убегает за край фермы), в 17:00 возвращается и несёт грибы к дому
var _away = hh_away();
if (_away && fstate != "gone" && !(fstate == "walk" && after == "gone")) { carry = false; farm_go(N_EDGE, 1.2, "gone"); }
if (fstate == "gone") {
    near = false;
    if (!_away) { node = N_EDGE; x = NODES[node][0]; y = NODES[node][1]; carry = true; farm_go(N_HOME, 1.2, "idle"); }
    exit;
}
if (carry && fstate != "walk") carry = false;''')
code(f'{F}/Step_0.gml', '''if (fstate == "sleep") { dialog_seq_start([mz_note("", ["Ежонок сладко сопит клубочком.", "Не будем будить."])], ""); exit; }
if (global.hhp.bed_made) mz_choice("Ежонок", "", ["Погладить", "Поговорить", "Грибница", "Пока"], ["hh_pet", "hh_talk", "hh_bed", ""]);
else                     mz_choice("Ежонок", "", ["Погладить", "Поговорить", "Пока"], ["hh_pet", "hh_talk", ""]);''',
'''if (fstate == "sleep") { dialog_seq_start([mz_note("", ["Ежонок сладко сопит клубочком.", "Не будем будить."])], ""); exit; }
var _o = ["Погладить", "Поговорить"], _e = ["hh_pet", "hh_talk"];
if (global.hhp.bed_made) { array_push(_o, "Грибница"); array_push(_e, "hh_bed"); }
if (!global.hhp.house_built && inventory_get_amount("kit_pen") > 0) { array_push(_o, "Поселить в домик"); array_push(_e, "hh_house_build"); }   // b86
array_push(_o, "Пока"); array_push(_e, "");
mz_choice("Ежонок", "", _o, _e);''')
code(f'{F}/Draw_0.gml', 'var _xs = 1, _z = 0;\n', 'if (farm && fstate == "gone") exit;                         // в лесу за грибами (b86)\nvar _xs = 1, _z = 0;\n')
code(f'{F}/Draw_0.gml', '''    if (fstate == "pet") hh_draw_heart(x, y - 24 - (70 - pet_t) * 0.25, min(1, pet_t / 20));''',
'''    if (fstate == "pet") hh_draw_heart(x, y - 24 - (70 - pet_t) * 0.25, min(1, pet_t / 20));
    if (carry) draw_sprite_ext(spr_forest_mushroom_brown, 0, round(x), round(y - 20), 0.5, 0.5, 0, c_white, 1);   // origin гриба — низ по центру   // несёт гриб из леса''')

# ---------- домик с загоном и грибы у дома ----------
import shutil
for o in ('obj_hh_pen', 'obj_hh_stash'):
    if os.path.exists(f'{P}/objects/{o}'): shutil.rmtree(f'{P}/objects/{o}')
B = FRONT_Y; H = pen.height; W = pen.width
gm_res.obj(P, 'obj_hh_pen', None, None, {
    (0, 0, 'Create_0.gml'): f'''// ===== ДОМИК ЕЖОНКА С ЗАГОНОМ (CREATE), b86 — набор «Домик и загон» изобретателя, x0.75 =====
// Сарайчик и боковая изгородь — этот объект (глубина по полу сарая), передняя изгородь с калиткой — obj_mz_deco
// (глубина по низу: Макс внутри загона — за ней). Твёрдые только основания: сарай, бока, передние пролёты; калитка открыта.
depth = -(y + 76);
var _f = instance_create_depth(x, y, -(y + {H}), obj_mz_deco); _f.sprite_index = spr_hh_pen_front;
var _w = [[28, 40, 140, 76], [0, 50, 14, {H}], [{W - 14}, 50, {W}, {H}], [0, {H - 14}, 60, {H}], [107, {H - 14}, {W}, {H}]];
for (var i = 0; i < array_length(_w); i++) {{
    var _o = instance_create_depth(x + _w[i][0], y + _w[i][1], 0, obj_wall);
    _o.image_xscale = (_w[i][2] - _w[i][0]) / 32; _o.image_yscale = (_w[i][3] - _w[i][1]) / 32; _o.visible = false;
}}
''',
    (8, 0, 'Draw_0.gml'): '// ===== ДОМИК ЕЖОНКА (DRAW) =====\ndraw_sprite(spr_hh_pen_back, 0, x, y);\n'}, solid=False)
gm_res.obj(P, 'obj_hh_stash', None, None, {
    (0, 0, 'Create_0.gml'): '// ===== ГРИБЫ У ДОМА ЕЖОНКА (CREATE), b86 — global.hhp.stash; E — забрать =====\nnear = false;\ndepth = -y;\n',
    (3, 0, 'Step_0.gml'): '''// ===== ГРИБЫ У ДОМА ЕЖОНКА (STEP) =====
hh_trip_update();
depth = -y;
near = false;
if (global.hhp.stash <= 0 || !instance_exists(obj_max)) exit;
near = point_distance(x, y, max_fx(), max_fy()) < 36;
with (obj_mz_friend) if (farm && fstate != "gone" && point_distance(x, y, max_fx(), max_fy()) < point_distance(other.x, other.y, max_fx(), max_fy())) other.near = false;   // ежонок ближе — подсказка у него
if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) exit;
if (keyboard_check_pressed(ord("E"))) hh_on_event("hh_take_mushrooms");
''',
    (8, 0, 'Draw_0.gml'): '''// ===== ГРИБЫ У ДОМА ЕЖОНКА (DRAW): до трёх грибков кучкой =====
var _n = min(global.hhp.stash, 3);
for (var i = 0; i < _n; i++) draw_sprite_ext(spr_forest_mushroom_brown, 0, round(x - 9 + i * 9), round(y - (i mod 2) * 3), 0.6, 0.6, 0, c_white, 1);   // origin — низ по центру
if (near && !global.control_locked && !instance_exists(obj_ui_dialog_seq) && !instance_exists(obj_ui_choice))
    draw_hint("[E] Забрать грибы (" + string(global.hhp.stash) + ")", x, y - 26, true);
'''}, solid=False)
gm_res.add_to_yyp(P, ['obj_hh_pen', 'obj_hh_stash'])
print('b86 ok')
