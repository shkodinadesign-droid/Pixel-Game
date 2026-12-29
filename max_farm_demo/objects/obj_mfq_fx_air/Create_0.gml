// ===== ФЕРМА: ВЕТЕР, ЛЕТЯЩИЕ ЛИСТЬЯ, СТОЛБЫ СВЕТА С ПЫЛИНКАМИ (CREATE), b94 =====
// Создаётся obj_mfq_decor после украшений. Здесь же статичные курицы, вывески, подсолнухи и кусты
// заменяются живыми курицами obj_mfq_hen.
depth = -1500;
t = 0;
gust_t = irandom_range(600, 1200); gust_dir = 1; gust_boost = 0;

// --- курицы и цыплята (спрайт смотрит вправо; ноги курицы — (12,26) от левого верха)
var _hens = [];
with (obj_mz_deco) {
    if (sprite_index == spr_mfq_hen) { array_push(_hens, [x + 12 * image_xscale, y + 26]); instance_destroy(); }
    else if (sprite_index == spr_mfq_chicks) instance_destroy();
}
var _lead = noone;
for (var i = 0; i < array_length(_hens); i++) {
    var _h = instance_create_depth(_hens[i][0], _hens[i][1], -_hens[i][1], obj_mfq_hen);
    _h.kind = 0; _h.face = (i == 0) ? 1 : -1;
    if (_lead == noone) _lead = _h;
}
if (_lead != noone) for (var k = 0; k < 2; k++) {
    var _c = instance_create_depth(_lead.x - 16 - k * 8, _lead.y + 3 + k * 3, 0, obj_mfq_hen);
    _c.kind = 1; _c.part = k; _c.leader = _lead;
}

// --- блики на окнах (по зданию — свой объект на глубине здания) и искорки
var _win = [[obj_barn, [[83, 170, 29, 25]]], [obj_home, [[425, 122, 30, 23], [402, 180, 28, 30]]],
            [obj_bakery_outside, [[997, 195, 68, 35]]]];
for (var i = 0; i < array_length(_win); i++) {
    var _b = instance_find(_win[i][0], 0);
    if (_b == noone) continue;
    var _g = instance_create_depth(0, 0, _b.depth - 1, obj_mfq_shine);
    _g.rects = _win[i][1]; _g.target = _b;
    _g.timers = []; for (var j = 0; j < array_length(_g.rects); j++) array_push(_g.timers, -irandom_range(60, 420));
}
sparks = [];                                            // [x, y, таймер] — фонари (стекло), бидон, лейка
var _sp = [[306, 135], [538, 372], [1133, 608], [22, 243], [389, 618]];
for (var i = 0; i < array_length(_sp); i++) array_push(sparks, [_sp[i][0], _sp[i][1], -irandom_range(30, 300)]);
lamps = [[309, 140], [535, 377], [1136, 613]];          // тёплое свечение у стекла фонарей

// --- столбы света: низ (cx, cy) на земле, верх смещён вправо-вверх; пылинки u — по высоте, v — поперёк
beams = [[430, 578], [760, 610]];
motes = [];
for (var i = 0; i < array_length(beams); i++) repeat (18)
    array_push(motes, { b: i, u: random(1), v: random_range(-0.8, 0.8), du: random_range(-0.0012, 0.0012), ph: random(6.28) });

// --- листья на траве (рисует obj_mfq_fx_ground), полёт — здесь
leaf_pts = [[70, 110], [250, 84], [470, 98], [860, 112], [1010, 122], [1230, 150], [300, 300], [520, 302], [780, 305],
            [1100, 306], [420, 446], [560, 470], [740, 600], [960, 612], [1110, 640], [470, 690], [700, 690], [1240, 470]];
leaves = [];
for (var i = 0; i < array_length(leaf_pts); i++)
    array_push(leaves, { x: leaf_pts[i][0] + irandom_range(-6, 6), y: leaf_pts[i][1] + irandom_range(-4, 4), gy: 0, st: "ground",
                         f: choose(0, 2), col: choose(make_color_rgb(214, 160, 80), make_color_rgb(165, 160, 80), c_white),
                         vx: 0, vy: 0, t: 0, off: false });
