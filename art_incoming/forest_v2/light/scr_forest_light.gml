// ===== СВЕТ ЛЕСА МАГИИ (rm_magic_path) =====
// Карта света: холодная тёмная основа + мягкие пятна от источников, накладывается на кадр умножением x2
// (0.5 в карте = цвет без изменений, 1.0 = вдвое ярче). Поверх — лёгкое свечение, лунные лучи, виньетка.
// Спрайты: spr_light_soft (128x128, центр), spr_light_walkmask (192x144, начало 0,0, растянута x16),
// spr_light_rays (420x360, центр), spr_light_vignette (240x135, начало 0,0, растянута x4).
// Вызовы: forest_light_init() — Create, forest_light_draw() — Draw End, forest_light_free() — Clean Up (obj_mystic_forest).

#macro FLIGHT_AMBIENT  make_color_rgb(74, 77, 102)   // основа (темнее — меньше числа)
#macro FLIGHT_WALK     make_color_rgb(26, 26, 22)    // насколько проходимое светлее чащи
#macro FLIGHT_GLOW     1                             // общая сила свечения (0 — выключить)

function forest_light_init() {
    fl_surf = -1; fl_list = []; fl_ready = false;
    // лунные лучи — центры восьми опушек (b68_layout.json, glades)
    fl_rays = [[880, 592], [1600, 672], [2560, 832], [256, 1328], [992, 1456], [2528, 1904], [1520, 2112], [304, 208]];
}
/// Собрать неподвижные источники один раз, когда все экземпляры комнаты уже созданы
function forest_light_collect() {
    fl_ready = true;
    // [объект, смещение по y, радиус, цвет, сила в карте 0..1, сила свечения 0..1]
    var _d = [
        [obj_mp_bells,     -24, 78,  make_color_rgb(64, 242, 242),  0.28, 0.13],
        [obj_mf_bells,     -24, 78,  make_color_rgb(64, 242, 242),  0.28, 0.13],
        [obj_mp_mushrooms, -18, 72,  make_color_rgb(191, 102, 255), 0.31, 0.14],
        [obj_mp_runestone, -20, 130, make_color_rgb(64, 255, 191),  0.38, 0.16],
        [obj_magic_tree_1, -52, 190, make_color_rgb(191, 255, 89),  0.38, 0.13],
        [obj_magic_tree_3, -52, 190, make_color_rgb(191, 255, 89),  0.38, 0.13],
        [obj_magic_tree_7, -52, 190, make_color_rgb(64, 255, 230),  0.38, 0.13],
        [obj_magic_tree_8, -52, 190, make_color_rgb(255, 217, 102), 0.38, 0.13]
    ];
    var _list = fl_list;
    for (var i = 0; i < array_length(_d); i++) {
        var _s = _d[i];
        with (_s[0]) array_push(_list, { x: x, y: y + _s[1], r: _s[2], c: _s[3], a: _s[4], g: _s[5], ph: random(100) });
    }
}
function forest_light_draw() {
    if (!fl_ready) forest_light_collect();
    var _cam = view_camera[0];
    var _cx = camera_get_view_x(_cam), _cy = camera_get_view_y(_cam);
    var _cw = camera_get_view_width(_cam), _ch = camera_get_view_height(_cam);
    var _filter = gpu_get_texfilter();
    gpu_set_texfilter(true);                                       // свет мягкий; пиксель-арт уже нарисован

    // ---- 1. карта света ----
    if (!surface_exists(fl_surf)) fl_surf = surface_create(_cw, _ch);
    surface_set_target(fl_surf);
    draw_clear_alpha(FLIGHT_AMBIENT, 1);
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(spr_light_walkmask, 0, -_cx, -_cy, 16, 16, 0, FLIGHT_WALK, 1);
    for (var i = 0; i < array_length(fl_list); i++) {
        var _l = fl_list[i];
        if (_l.x < _cx - _l.r || _l.x > _cx + _cw + _l.r || _l.y < _cy - _l.r || _l.y > _cy + _ch + _l.r) continue;
        var _k = _l.r / 64, _p = 0.92 + 0.08 * sin(current_time / 900 + _l.ph);
        draw_sprite_ext(spr_light_soft, 0, _l.x - _cx, _l.y - _cy, _k, _k * 0.87, 0, _l.c, _l.a * _p);
    }
    with (obj_treasure_chest) if (!opened)
        draw_sprite_ext(spr_light_soft, 0, x - _cx, y - 14 - _cy, 1.34, 1.17, 0, make_color_rgb(255, 178, 64), 0.30);
    if (instance_exists(obj_max))                                  // тёплый свет вокруг Макс
        draw_sprite_ext(spr_light_soft, 0, max_fx() - _cx, max_fy() - 18 - _cy, 2.97, 2.58, 0, make_color_rgb(255, 209, 140), 0.31);
    surface_reset_target();

    // ---- 2. наложить на кадр: 2 * карта * кадр ----
    gpu_set_colorwriteenable(true, true, true, false);
    gpu_set_blendmode_ext(bm_dest_color, bm_src_color);
    draw_surface_stretched(fl_surf, _cx, _cy, _cw, _ch);

    // ---- 3. свечение и лунные лучи ----
    gpu_set_blendmode(bm_add);
    for (var i = 0; i < array_length(fl_list); i++) {
        var _l = fl_list[i];
        if (_l.x < _cx - _l.r || _l.x > _cx + _cw + _l.r || _l.y < _cy - _l.r || _l.y > _cy + _ch + _l.r) continue;
        var _k = _l.r * 0.7 / 64;
        draw_sprite_ext(spr_light_soft, 0, _l.x, _l.y, _k, _k * 0.87, 0, _l.c, _l.g * FLIGHT_GLOW);
    }
    for (var i = 0; i < array_length(fl_rays); i++) {
        var _r = fl_rays[i];
        if (_r[0] < _cx - 210 || _r[0] > _cx + _cw + 210 || _r[1] < _cy - 180 || _r[1] > _cy + _ch + 180) continue;
        draw_sprite_ext(spr_light_rays, 0, _r[0], _r[1], 1, 1, 0, c_white, 0.13 + 0.02 * sin(current_time / 2600 + i));
    }
    // ---- 4. виньетка ----
    gpu_set_blendmode(bm_normal);
    draw_sprite_ext(spr_light_vignette, 0, _cx, _cy, _cw / 240, _ch / 135, 0, c_white, 1);
    gpu_set_colorwriteenable(true, true, true, true);
    gpu_set_texfilter(_filter);
    draw_set_alpha(1); draw_set_color(c_white);
}
function forest_light_free() { if (surface_exists(fl_surf)) surface_free(fl_surf); }

/// Тени под деревьями и персонажами. Вызывать из Draw объекта obj_forest_shadows (depth 460: выше тайлов, ниже всего остального)
function forest_shadows_draw() {
    var _cam = view_camera[0];
    var _x1 = camera_get_view_x(_cam) - 60, _y1 = camera_get_view_y(_cam) - 20;
    var _x2 = _x1 + camera_get_view_width(_cam) + 120, _y2 = _y1 + camera_get_view_height(_cam) + 40;
    draw_set_color(make_color_rgb(12, 8, 28)); draw_set_alpha(0.45);
    with (obj_village_prop) if (x > _x1 && x < _x2 && y > _y1 && y < _y2 && sprite_height > 90)
        draw_ellipse(x - 30, y - 11, x + 30, y + 7, false);
    with (obj_enemy) if (emerged && state != "dead") draw_ellipse(x - 12, y - 5, x + 12, y + 3, false);
    with (obj_gilbert) if (state != "burst") draw_ellipse(x - 12, y - 5, x + 12, y + 3, false);
    with (obj_puf) draw_ellipse(x - 12, y - 5, x + 12, y + 3, false);
    with (obj_max) draw_ellipse(max_fx() - 12, max_fy() - 5, max_fx() + 12, max_fy() + 3, false);
    draw_set_alpha(1); draw_set_color(c_white);
}
