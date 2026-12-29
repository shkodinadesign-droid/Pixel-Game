# b97: таинственные ямки в Предлесье -> маленькая пещера (вид сбоку, как rm_cave), рубины и янтарь, лестница наверх.
# - spr_feq_pit (ямка с каменным кольцом и верхом лестницы), spr_amber_icon (янтарь, в стиле spr_ruby_icon) — рисуются здесь;
# - obj_feq_pit: две ямки (A — луг у грибов на востоке, B — песчаная поляна за сундуком); у ямки [E] Спуститься;
# - rm_forest_pit + obj_pit_controller: один экран 960x540, Макс падает из отверстия в потолке, уступы и глыбы,
#   сталактиты, кристаллы, грибы; по 3 камня в каждой ямке (рубины и янтарь), снова появляются на следующий день;
#   у лестницы [E] Вылезти — Макс поднимается и выходит у той же ямки;
# - предмет "amber" (Янтарь) в базе предметов и иконках.
# python3 b97_forest_pits.py <project>
import sys, os, re, math, shutil, uuid
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim, gm_res
from PIL import Image

P = sys.argv[1]
PITS = [('A', 1540, 740), ('B', 1330, 470)]                    # центр ямки в Предлесье

# ---------------------------------------------------------------- графика
def pit_sprite():
    W, H = 48, 30; im = Image.new('RGBA', (W, H), (0, 0, 0, 0)); p = im.load()
    cx, cy = 23.5, 15.5
    def ell(x, y, rx, ry): return ((x - cx) / rx) ** 2 + ((y - cy) / ry) ** 2
    for y in range(H):
        for x in range(W):
            e_out, e_in = ell(x, y, 23, 13.5), ell(x, y + 1, 16.5, 8.5)
            if e_out > 1: continue
            if e_in <= 1:                                                     # провал: сверху виден край стенки, к центру темнее
                d = ell(x, y + 1, 16.5, 8.5)
                top_wall = y < cy - 2 and d > 0.45
                p[x, y] = (74, 54, 40, 255) if top_wall else ((40, 30, 30, 255) if d > 0.55 else (22, 16, 20, 255))
            elif e_out > 0.86: p[x, y] = (62, 42, 28, 255)                     # тёмная кромка
            else: p[x, y] = (122, 86, 52, 255) if (x + y) % 5 else (138, 100, 62, 255)   # утоптанная земля
    for k in range(11):                                                        # камни по кольцу
        a = k / 11 * 2 * math.pi + 0.3
        sx, sy = round(cx + math.cos(a) * 19.5), round(cy + math.sin(a) * 11)
        for dy in range(-1, 2):
            for dx in range(-2, 2):
                if abs(dx + 0.5) + abs(dy) > 2.2: continue
                c = (150, 146, 136) if dy < 0 else ((112, 108, 100) if dy == 0 else (84, 80, 74))
                if 0 <= sx + dx < W and 0 <= sy + dy < H: p[sx + dx, sy + dy] = c + (255,)
        if 0 <= sx - 1 < W and 0 <= sy - 1 < H: p[sx - 1, sy - 1] = (190, 186, 176, 255)
    for x in (19, 28):                                                         # верх лестницы над задней стенкой
        for y in range(5, 15):
            p[x, y] = (70, 46, 28, 255); p[x + 1, y] = (156, 108, 62, 255)
    for y in (8, 11, 14):
        for x in range(20, 28): p[x, y] = (138, 94, 54, 255)
        for x in range(20, 28): p[x, y + 1] = (80, 54, 32, 255) if y < 14 else p[x, y + 1]
    for x, y in ((3, 13), (4, 12), (44, 14), (43, 13), (10, 4), (11, 3), (36, 4), (37, 3), (8, 26), (40, 25)):   # травинки
        if 0 <= x < W and 0 <= y < H: p[x, y] = (96, 146, 62, 255)
        if 0 <= x + 1 < W and 0 <= y + 1 < H: p[x + 1, y + 1] = (70, 112, 50, 255)
    return im

def amber_sprite():
    im = Image.new('RGBA', (32, 32), (0, 0, 0, 0)); p = im.load()
    cx, cy = 15.5, 17
    for y in range(32):
        for x in range(32):
            rx = 9.5 if y > cy else 9.5 - (cy - y) * 0.18                    # капля: чуть уже кверху
            e = ((x - cx) / rx) ** 2 + ((y - cy) / 8.5) ** 2
            if e > 1: continue
            if e > 0.78: c = (92, 42, 12)
            elif (x - cx) + (y - cy) > 4: c = (176, 88, 20)
            elif (x - cx) + (y - cy) < -5: c = (248, 186, 74)
            else: c = (222, 132, 32)
            p[x, y] = c + (255,)
    for x, y in ((11, 12), (12, 12), (11, 13), (13, 11), (12, 11)): p[x, y] = (255, 242, 196, 255)   # блик
    for x, y in ((17, 18), (18, 18), (17, 19)): p[x, y] = (120, 64, 18, 255)                       # мошка внутри
    return im

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
for n, im in (('spr_feq_pit', pit_sprite()), ('spr_amber_icon', amber_sprite())):
    b = im.getbbox(); gm_anim.sprite(P, n, [frames_of(im)], (0, 0), (b[0], b[1], b[2] - 1, b[3] - 1), 1, ('Sprites', 'folders/Sprites.yy'))

# ---------------------------------------------------------------- ямка в Предлесье
PIT_CREATE = r'''// ===== ПРЕДЛЕСЬЕ: ТАИНСТВЕННАЯ ЯМКА (CREATE), b97 =====
// x, y — центр ямки (спрайт 48x30). pit_id задаёт obj_feq_decor. [E] — спуститься в rm_forest_pit.
pit_id = "A"; near = false; t = irandom(200); spark_t = -irandom_range(40, 160); spark_x = 0; spark_y = 0;
depth = 365;                                  // над лугом и тенями Предлесья, под Макс и предметами
'''
PIT_STEP = r'''// ===== ПРЕДЛЕСЬЕ: ЯМКА (STEP), b97 =====
t++;
if (++spark_t > 36) { spark_t = -irandom_range(90, 200); spark_x = x + irandom_range(-12, 12); spark_y = y + irandom_range(-6, 4); }
near = false;
if (!instance_exists(obj_max) || global.control_locked || instance_exists(obj_ui_dialog_seq)) exit;
var _p = instance_find(obj_max, 0);
var _fx = (_p.bbox_left + _p.bbox_right) * 0.5, _fy = _p.bbox_bottom;
near = point_distance(_fx, _fy, x, y + 8) < 34;
if (near && keyboard_check_pressed(ord("E"))) {
    global.pit_id = pit_id;
    global.pit_return_x = x - 16; global.pit_return_y = y + 22 - 45;      // выход: Макс у южного края ямки
    global.side_spawn = "pit";
    global.control_locked = true;
    audio_play_sound(snd_dig_soil, 0, false, 0.4, 0, 0.7);
    room_goto(rm_forest_pit);
}
'''
PIT_DRAW = r'''// ===== ПРЕДЛЕСЬЕ: ЯМКА (DRAW), b97 — из глубины чуть светится мятным, изредка искра =====
draw_sprite(spr_feq_pit, 0, x - 24, y - 15);
gpu_set_blendmode(bm_add);
draw_set_alpha(0.07 + 0.03 * sin(t * 0.04)); draw_set_color(make_color_rgb(110, 220, 190));
draw_ellipse(x - 14, y - 6, x + 14, y + 8, false);
gpu_set_blendmode(bm_normal);
if (spark_t >= 0) {
    var _k = sin(pi * spark_t / 36), _r = (_k > 0.6) ? 2 : 1;
    draw_set_alpha(0.9 * _k); draw_set_color(make_color_rgb(190, 255, 230));
    draw_point(spark_x, spark_y);
    draw_line(spark_x - _r, spark_y, spark_x + _r + 1, spark_y); draw_line(spark_x, spark_y - _r, spark_x, spark_y + _r + 1);
}
draw_set_alpha(1); draw_set_color(c_white);
'''
PIT_DRAW_END = r'''// ===== ПРЕДЛЕСЬЕ: ЯМКА (DRAW END), b97 — подсказка поверх всего =====
if (near) draw_hint("[E] Спуститься", x, y - 24, true);
'''

# ---------------------------------------------------------------- комната-пещера
CTRL_CREATE = r'''// ===== ЯМКА ПРЕДЛЕСЬЯ — МАЛЕНЬКАЯ ПЕЩЕРА (CREATE), b97 =====
// Вид сбоку, один экран. Макс падает из отверстия в потолке (X 128..192), там же лестница наверх.
// Уступы и глыбы, сталактиты и кристаллы как в старой пещере; в каждой ямке 3 камня (рубины, янтарь) —
// подобранные снова появляются на следующий день (global.pit_gems: ключ -> день).
side_room_begin();
FLOOR_Y = 470; HOLE_X1 = 128; HOLE_X2 = 192; LADDER_X = 150;
side_solid(0, 0, HOLE_X1, 90, "stone");
side_solid(HOLE_X2, 0, 960, 90, "stone");
side_solid(0, 90, 24, FLOOR_Y, "stone");              // стены
side_solid(936, 90, 960, FLOOR_Y, "stone");
side_solid(0, FLOOR_Y, 960, 540, "floor");
side_solid(300, 390, 420, 402, "ledge", true);
side_solid(520, 425, 580, FLOOR_Y, "rock");
side_solid(640, 350, 780, 362, "ledge", true);
side_solid(830, 432, 872, FLOOR_Y, "rock");

pit = (variable_global_exists("pit_id")) ? global.pit_id : "A";
if (!variable_global_exists("pit_gems")) global.pit_gems = {};
var _lay = (pit == "B") ? [["amber", 710, 350], ["ruby", 550, 425], ["ruby", 905, 470]]
                        : [["ruby", 710, 350], ["amber", 360, 390], ["amber", 905, 470]];
gems = [];
for (var i = 0; i < array_length(_lay); i++) {
    var _k = pit + "_" + string(i);
    var _got = variable_struct_exists(global.pit_gems, _k) && global.pit_gems[$ _k] == battle_day();
    array_push(gems, { kind: _lay[i][0], x: _lay[i][1], y: _lay[i][2], key: _k, got: _got, ph: random(6.28) });
}
pick_txt = ""; pick_t = 0; pick_x = 0; pick_y = 0;

global.side_spawn = "";
max_side = instance_create_depth(LADDER_X + 4, -60, -100, obj_max_side);   // падает сверху
climb = false; leaving = false; ladder_near = false;
unlock_wait = 3; first = !variable_global_exists("pit_seen"); intro_t = 50;
light_surf = -1; flick = 0;
cave_backdrop_init();
deco = [];
var _bg = make_color_rgb(150, 140, 160);
cave_deco_add(spr_cave_deco_root_a, 230, 90);
cave_deco_add(spr_cave_deco_stal_b, 300, 90);
cave_deco_add(spr_cave_deco_stal_a, 470, 90);
cave_deco_add(spr_cave_deco_moss, 590, 90);
cave_deco_add(spr_cave_deco_stal_c, 820, 90);
cave_deco_add(spr_cave_deco_root_b, 900, 90, -1);
cave_deco_add(spr_cave_deco_mush_b, 70, FLOOR_Y);
cave_deco_add(spr_cave_deco_flower, 260, FLOOR_Y);
cave_deco_add(spr_cave_deco_crystal_small, 450, FLOOR_Y, 1, c_white, make_color_rgb(50, 20, 70));
cave_deco_add(spr_cave_deco_stalag_small, 620, FLOOR_Y, 1, _bg);
cave_deco_add(spr_cave_deco_shell, 690, FLOOR_Y);
cave_deco_add(spr_cave_deco_stalag_big, 790, FLOOR_Y, 1, _bg);
cave_deco_add(spr_cave_deco_crystal_mid, 930, FLOOR_Y, -1, c_white, make_color_rgb(60, 25, 80));
cave_fx_init();
snd_amb = audio_play_sound(snd_cave_ambience, 0, true, 0);
audio_sound_gain(snd_amb, 0.4, 1200);
depth = 290;
'''
CTRL_STEP = r'''// ===== ЯМКА — МАЛЕНЬКАЯ ПЕЩЕРА (STEP), b97 =====
flick += 1;
if (unlock_wait > 0) { unlock_wait -= 1; if (unlock_wait == 0) global.control_locked = false; }
cave_fx_step();
if (pick_t > 0) pick_t -= 1;
var _m = max_side;
if (!instance_exists(_m) || leaving) exit;
var _mx = _m.x + SIDE_BW * 0.5, _feet = _m.y + SIDE_BH;

if (first && _m.on_ground && !global.control_locked) {
    if (--intro_t <= 0) {
        first = false; global.pit_seen = true;
        dialog_seq_start([forest_page("max", ["Ого, под ямкой целая пещерка!", "Что это там блестит?"])], "");
    }
}
// камни: подобрать, коснувшись
for (var i = 0; i < array_length(gems); i++) {
    var g = gems[i];
    if (g.got) continue;
    g.ph += 0.05;
    if (_mx > g.x - 12 && _mx < g.x + 12 && _feet > g.y - 30 && _feet < g.y + 6) {
        g.got = true; global.pit_gems[$ g.key] = battle_day();
        inventory_add(g.kind, 1);
        audio_play_sound(snd_harvest, 0, false, 0.6, 0, 1.2);
        pick_txt = (g.kind == "ruby") ? "+1 Рубинчик" : "+1 Янтарь"; pick_t = 70; pick_x = g.x; pick_y = g.y - 20;
    }
}
// лестница: стоит у неё — [E] Вылезти; подъём сценой, наверху — назад к ямке в Предлесье
ladder_near = !climb && _m.on_ground && abs(_mx - (LADDER_X + 10)) < 20 && !global.control_locked;
if (ladder_near && keyboard_check_pressed(ord("E"))) { climb = true; _m.frozen = true; }
if (climb) {
    _m.vsp = 0; _m.x = lerp(_m.x, LADDER_X + 3, 0.3); _m.y -= 2;
    if (_m.y < -SIDE_BH - 10) {
        leaving = true;
        global.next_spawn_tag = undefined;
        global.next_spawn_x = variable_global_exists("pit_return_x") ? global.pit_return_x : 1524;
        global.next_spawn_y = variable_global_exists("pit_return_y") ? global.pit_return_y : 717;
        global.spawn_facing = "down";
        global.control_locked = true;
        room_goto(rm_forest_entrance);
    }
}
'''
CTRL_DRAW = r'''// ===== ЯМКА — МАЛЕНЬКАЯ ПЕЩЕРА (DRAW): фон, поверхности, лестница, камни =====
cave_draw_backdrop();
// столб дневного света из отверстия (под светом — чтобы стенка за лестницей была видна)
side_draw_solids();
cave_deco_draw();
// лестница: две жерди и перекладины от пола до отверстия
var _lx = LADDER_X;
draw_set_color(make_color_rgb(70, 46, 28)); draw_rectangle(_lx, -10, _lx + 2, FLOOR_Y - 1, false); draw_rectangle(_lx + 18, -10, _lx + 20, FLOOR_Y - 1, false);
draw_set_color(make_color_rgb(150, 104, 60)); draw_rectangle(_lx + 1, -10, _lx + 1, FLOOR_Y - 1, false); draw_rectangle(_lx + 19, -10, _lx + 19, FLOOR_Y - 1, false);
for (var _ry = 6; _ry < FLOOR_Y - 4; _ry += 22) {
    draw_set_color(make_color_rgb(138, 94, 54)); draw_rectangle(_lx + 3, _ry, _lx + 17, _ry + 1, false);
    draw_set_color(make_color_rgb(80, 54, 32)); draw_rectangle(_lx + 3, _ry + 2, _lx + 17, _ry + 2, false);
}
// камни: иконка в половину размера, покачивается на 1 px
for (var i = 0; i < array_length(gems); i++) {
    var g = gems[i]; if (g.got) continue;
    var _spr = (g.kind == "ruby") ? spr_ruby_icon : spr_amber_icon;
    var _by = round(sin(g.ph) * 1);
    draw_set_alpha(0.35); draw_set_color(c_black); draw_ellipse(g.x - 6, g.y - 2, g.x + 6, g.y + 1, false); draw_set_alpha(1);
    draw_sprite_ext(_spr, 0, g.x - 8, g.y - 14 + _by, 0.5, 0.5, 0, c_white, 1);
}
draw_set_color(c_white);
// во время подъёма Макс рисуется спиной (поднимается по лестнице)
if (climb && instance_exists(max_side)) {
    max_side.visible = false;
    draw_sprite(spr_max_walk_up, (flick div 8) mod sprite_get_number(spr_max_walk_up), max_side.x - 9, max_side.y - 7);
}
'''
CTRL_DRAW_END = r'''// ===== ЯМКА — МАЛЕНЬКАЯ ПЕЩЕРА (DRAW END): свет — день из отверстия, фонарь, камни светятся =====
var _m = max_side;
var _amb = global.has_lantern ? make_color_rgb(178, 172, 186) : make_color_rgb(158, 152, 168);   // неглубоко — светлее старой пещеры
light_surf = cave_light_begin(light_surf, _amb);
var _day = make_color_rgb(110, 104, 84);
draw_primitive_begin(pr_trianglestrip);                                         // столб света из отверстия, расширяется книзу
draw_vertex_color(HOLE_X1, 0, _day, 1); draw_vertex_color(HOLE_X2, 0, _day, 1);
draw_vertex_color(HOLE_X1 - 50, FLOOR_Y, _day, 0.6); draw_vertex_color(HOLE_X2 + 50, FLOOR_Y, _day, 0.6);
draw_primitive_end();
cave_light_circle((HOLE_X1 + HOLE_X2) / 2, FLOOR_Y - 10, 110, make_color_rgb(70, 66, 50));
if (instance_exists(_m) && global.has_lantern) {
    var _lx = cave_lantern_x(_m), _ly = cave_lantern_y(_m);
    cave_light_circle(_lx + _m.facing * 30, _ly, 220 + sin(flick / 9) * 3, make_color_rgb(90, 66, 34));
    cave_light_circle(_lx, _ly, 90, make_color_rgb(50, 36, 16));
}
for (var i = 0; i < array_length(gems); i++) {
    var g = gems[i]; if (g.got) continue;
    cave_light_circle(g.x, g.y - 8, 40 + sin(flick / 20 + i) * 3, (g.kind == "ruby") ? make_color_rgb(110, 30, 40) : make_color_rgb(110, 70, 20));
}
cave_deco_lights(flick);
cave_light_end(light_surf);
side_draw_edges(0.35);
cave_deco_glow(flick);
// пылинки в столбе света и искорки камней
gpu_set_blendmode(bm_add);
draw_set_color(make_color_rgb(255, 236, 180));
for (var i = 0; i < 14; i++) {
    var _u = frac(i * 0.137 + flick * 0.0007 * (1 + (i mod 3))), _px = lerp(HOLE_X1 + 8, HOLE_X1 - 30, _u) + ((i * 37) mod 90) * lerp(0.5, 1.3, _u);
    draw_set_alpha(0.35 + 0.35 * sin(flick / 25 + i)); draw_point(round(_px), round(_u * FLOOR_Y));
}
for (var i = 0; i < array_length(gems); i++) {
    var g = gems[i]; if (g.got) continue;
    var _k = 0.5 + 0.5 * sin(flick / 14 + i * 2);
    draw_set_alpha(0.12 + 0.1 * _k); draw_set_color((g.kind == "ruby") ? make_color_rgb(255, 80, 100) : make_color_rgb(255, 170, 60));
    draw_circle(g.x, g.y - 8, 9, false);
    if (_k > 0.85) { draw_set_alpha(0.9); draw_set_color(c_white); draw_point(g.x - 3, g.y - 12); draw_point(g.x - 4, g.y - 12); draw_point(g.x - 3, g.y - 13); }
}
gpu_set_blendmode(bm_normal); draw_set_alpha(1); draw_set_color(c_white);
cave_fx_draw();
if (ladder_near) draw_hint("[E] Вылезти", LADDER_X + 10, max_side.y - 14, true);
if (pick_t > 0) {
    draw_set_font(fnt_ui); draw_set_halign(fa_center); draw_set_valign(fa_bottom);
    draw_set_alpha(min(1, pick_t / 20)); draw_set_color(make_color_rgb(255, 236, 170));
    text_draw(pick_x, pick_y - (70 - pick_t) * 0.3, pick_txt);
    draw_set_alpha(1); draw_set_halign(fa_left); draw_set_valign(fa_top); draw_set_color(c_white); draw_set_font(-1);
}
'''
CTRL_CLEAN = r'''// ===== ЯМКА — МАЛЕНЬКАЯ ПЕЩЕРА (CLEAN UP), b97 =====
if (surface_exists(light_surf)) surface_free(light_surf);
audio_stop_sound(snd_amb);
side_room_end();
'''

for n in ('obj_feq_pit', 'obj_pit_controller'):
    if os.path.exists(f'{P}/objects/{n}'): shutil.rmtree(f'{P}/objects/{n}')
gm_res.obj(P, 'obj_feq_pit', None, None, {(0, 0, 'Create_0.gml'): PIT_CREATE, (3, 0, 'Step_0.gml'): PIT_STEP,
                                          (8, 0, 'Draw_0.gml'): PIT_DRAW, (8, 73, 'Draw_73.gml'): PIT_DRAW_END}, solid=False)
gm_res.obj(P, 'obj_pit_controller', None, None, {(0, 0, 'Create_0.gml'): CTRL_CREATE, (3, 0, 'Step_0.gml'): CTRL_STEP,
                                                 (8, 0, 'Draw_0.gml'): CTRL_DRAW, (8, 73, 'Draw_73.gml'): CTRL_DRAW_END,
                                                 (12, 0, 'CleanUp_0.gml'): CTRL_CLEAN}, solid=False)
gm_res.add_to_yyp(P, ['obj_feq_pit', 'obj_pit_controller'])

# комната — по образцу rm_cave (один экран 960x540, один контроллер)
rd = f'{P}/rooms/rm_forest_pit'
if os.path.exists(rd): shutil.rmtree(rd)
os.makedirs(rd)
r = open(f'{P}/rooms/rm_cave/rm_cave.yy').read().replace('rm_cave', 'rm_forest_pit')
r = r.replace('obj_cave_controller', 'obj_pit_controller').replace('inst_CV_CTRL', 'inst_PIT_CTRL')
r = r.replace('"Width":1920,', '"Width":960,')
open(f'{rd}/rm_forest_pit.yy', 'w').write(r)
open(f'{rd}/RoomCreationCode.gml', 'w').write('// rm_forest_pit — Creation Code\n// Маленькая пещера под ямкой Предлесья (вид сбоку). Всё строит obj_pit_controller (b97).\n'
                                              'room_speed = 60;\nwith (obj_soil) visible = false;\nwith (obj_crop) visible = false;\n')
y = open(f'{P}/max_farm_demo.yyp').read()
if '"rooms/rm_forest_pit/rm_forest_pit.yy"' not in y:
    a = '    {"id":{"name":"rm_cave","path":"rooms/rm_cave/rm_cave.yy",},},'
    b = '    {"roomId":{"name":"rm_cave","path":"rooms/rm_cave/rm_cave.yy",},},'
    assert y.count(a) == 1 and y.count(b) == 1
    y = y.replace(a, a + '\n' + a.replace('rm_cave', 'rm_forest_pit')).replace(b, b + '\n' + b.replace('rm_cave', 'rm_forest_pit'))
    open(f'{P}/max_farm_demo.yyp', 'w').write(y)

def code(path, old, new):
    p = f'{P}/{path}'; t = open(p).read()
    if new in t: return
    assert t.count(old) == 1, (path, old[:60]); open(p, 'w').write(t.replace(old, new))
cp = f'{P}/objects/obj_feq_decor/Create_0.gml'; c = open(cp).read()
if 'obj_feq_pit' not in c:
    open(cp, 'w').write(c.rstrip('\n') + '\n\n// b97: таинственные ямки — спуск в маленькую пещеру (rm_forest_pit)\n'
        + ''.join(f'with (instance_create_depth({x}, {y}, 365, obj_feq_pit)) pit_id = "{k}";\n' for k, x, y in PITS))
code('scripts/scr_storage/scr_storage.gml',
     '    ds_map_add(global.item_database, "ruby",          { name: "Рубинчик",             category: "other", sell_price: 15, grow_days: 0, icon: spr_ruby_icon });   // из Гилберта, для крафта\n',
     '    ds_map_add(global.item_database, "ruby",          { name: "Рубинчик",             category: "other", sell_price: 15, grow_days: 0, icon: spr_ruby_icon });   // из Гилберта, для крафта\n'
     '    ds_map_add(global.item_database, "amber",         { name: "Янтарь",               category: "other", sell_price: 12, grow_days: 0, icon: spr_amber_icon });  // ямки Предлесья (b97)\n')
code('scripts/scr_storage/scr_storage.gml',
     '        case "ruby":               _spr = spr_ruby_icon;                     break;   // рубинчик (Гилберт)\n',
     '        case "ruby":               _spr = spr_ruby_icon;                     break;   // рубинчик (Гилберт)\n'
     '        case "amber":              _spr = spr_amber_icon;                    break;   // янтарь (ямки Предлесья, b97)\n')
print('b97 ok')
