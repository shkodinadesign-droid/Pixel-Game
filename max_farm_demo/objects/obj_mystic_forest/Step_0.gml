// ===== ТАЙНЫЙ ЛЕС (STEP) =====
// Роща (избушка и пруд): лягушонок с прыг-печеньем — пока бег не открыт. Если экземпляра в комнате нет — создаём сами (12-28).
if (!dark && !run_unlocked() && !instance_exists(obj_frog_cookie) && !variable_instance_exists(id, "frog_cookie_made")) {
    frog_cookie_made = true;
    instance_create_depth(2284, 832, -832, obj_frog_cookie);   // у камня со знаком (obj_mf_rune 2232,829)
}
// сова ухает время от времени
owl_timer -= 1;
if (owl_timer <= 0) {
    owl_timer = irandom_range(700, 1500);
    var _s = audio_play_sound(snd_owl, 0, false);
    audio_sound_gain(_s, random_range(0.18, 0.32), 0);
    audio_sound_pitch(_s, random_range(0.92, 1.06));
}
// светлячки
for (var i = 0; i < array_length(fireflies); i++) {
    var f = fireflies[i];
    f.ph += 1;
    f.dir += sin(f.ph / 40) * 3;
    f.x += lengthdir_x(f.sp, f.dir); f.y += lengthdir_y(f.sp, f.dir);
    if (f.x < 0) f.x += room_width; if (f.x > room_width) f.x -= room_width;
    if (f.y < 0) f.y += room_height; if (f.y > room_height) f.y -= room_height;
}
// огоньки деревьев: точки свечения по видам деревьев (смещения от основания ствола, с учётом масштаба)
if (!trees_scanned) {
    trees_scanned = true;
    var _defs = [[obj_magic_tree_1, -18, -60, 0], [obj_magic_tree_1, 16, -52, 0], [obj_magic_tree_3, -14, -40, 0], [obj_magic_tree_3, 18, -36, 0],
                 [obj_magic_tree_7, 6, -18, 1], [obj_magic_tree_7, -14, -12, 1], [obj_magic_tree_8, -2, -66, 2], [obj_magic_tree_8, 18, -50, 2]];
    for (var i = 0; i < array_length(_defs); i++) {
        var _d = _defs[i];
        with (_d[0]) array_push(other.tree_glows, { x: x + _d[1] * image_xscale, y: y + _d[2] * image_yscale, c: _d[3], ph: random(100) });
    }
}
