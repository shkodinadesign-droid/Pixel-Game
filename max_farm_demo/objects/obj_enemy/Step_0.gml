// ===== ВРАГ (STEP) — бродит рядом с домом, при встрече с Макс — экран встречи =====
tt++;
if (instance_exists(obj_battle) || global.control_locked) exit;
if (!puf_done()) exit;                       // пока сцена с Пуфом не пройдена — враги спят
if (wait > 0) wait--;
else if (point_distance(x, y, tx, ty) < 2) {
    wait = irandom_range(60, 160);
    tx = home_x + irandom_range(-48, 48); ty = home_y + irandom_range(-20, 20);
} else {
    var _a = point_direction(x, y, tx, ty), _nx = x + lengthdir_x(spd, _a), _ny = y + lengthdir_y(spd, _a);
    if (collision_point(_nx, _ny, obj_solid, false, true) == noone) { x = _nx; y = _ny; face = (tx < x) ? -1 : 1; }
    else { tx = x; ty = y; wait = 30; }
}
depth = -y;
if (instance_exists(obj_max) && point_distance(x, y, obj_max.x, obj_max.y) < 24) battle_start(id);
