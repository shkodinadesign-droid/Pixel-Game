// ===== ПОЛИВАЛКИ НА ФЕРМЕ — КОНТРОЛЛЕР (STEP) =====
prep_init();
if (global.sprinkler_morning > 0) global.sprinkler_morning--;
for (var i = 0; i < array_length(global.sprinklers); i++)          // брызги сразу после установки
    if (variable_struct_exists(global.sprinklers[i], "spray") && global.sprinklers[i].spray > 0) global.sprinklers[i].spray--;
ghost_on = false; ghost_pick = false; ghost_msg = "";
if (room != rm_farm || !instance_exists(obj_max)) { built_ver = -1; exit; }

// расставить поливалки в комнате (после входа на ферму и после каждого изменения)
if (built_ver != global.sprinkler_ver || instance_number(obj_sprinkler) != array_length(global.sprinklers)) {
    with (obj_sprinkler) instance_destroy();
    for (var i = 0; i < array_length(global.sprinklers); i++)
        with (instance_create_depth(global.sprinklers[i].x, global.sprinklers[i].y + 10, -101, obj_sprinkler)) idx = i;
    built_ver = global.sprinkler_ver;
}

// клетка перед Макс
var _p  = instance_find(obj_max, 0);
var _fx = (_p.bbox_left + _p.bbox_right) * 0.5, _fy = _p.bbox_bottom;
var _dx = 0, _dy = 0;
switch (_p.direction_facing) {
    case "left":  _dx = -1; break;
    case "right": _dx =  1; break;
    case "up":    _dy = -1; break;
    default:      _dy =  1; break;
}
ghost_x = sprinkler_snap(_fx + _dx * 24);
ghost_y = sprinkler_snap(_fy - 8 + _dy * 24);

if (_p.selected_sprinkler && inventory_get_amount("sprinkler") <= 0) _p.selected_sprinkler = false;
var _holding = _p.selected_sprinkler;
var _empty   = !_p.selected_sprinkler && _p.selected_seed == "" && !_p.selected_shovel && !_p.selected_watering_can;
var _idx     = sprinkler_at(ghost_x, ghost_y);
ghost_pick = (_idx >= 0) && (_holding || _empty);
ghost_on   = _holding && _idx < 0;
if (ghost_on) {
    var _soil = instance_position(ghost_x, ghost_y, obj_soil);
    ghost_ok = true;
    if (_soil != noone && _soil.has_seed) { ghost_ok = false; ghost_msg = "Здесь растение - поставь рядом"; }
    else if (collision_point(ghost_x, ghost_y, obj_solid, false, true) != noone
         ||  ghost_x < SOIL_CELL || ghost_y < SOIL_CELL || ghost_x > room_width - SOIL_CELL || ghost_y > room_height - SOIL_CELL) {
        ghost_ok = false; ghost_msg = "Сюда не встанет";
    }
}

if (global.control_locked || instance_exists(obj_ui_dialog_seq) || !keyboard_check_pressed(ord("E"))) exit;
if (ghost_pick) {                                          // снять
    array_delete(global.sprinklers, _idx, 1);
    global.sprinkler_ver++;
    inventory_add("sprinkler", 1);
    audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 0.8);
} else if (ghost_on && ghost_ok) {                         // поставить
    array_push(global.sprinklers, { x: ghost_x, y: ghost_y, spray: SPRINKLER_FIRST_SPRAY });
    global.sprinkler_ver++;
    // сразу пробный полив: брызги + вскопанные клетки в зоне этой поливалки становятся политыми
    var _rr = SPRINKLER_RADIUS * SOIL_CELL + 2, _gx = ghost_x, _gy = ghost_y;
    with (obj_soil) if (dug && abs(x - _gx) <= _rr && abs(y - _gy) <= _rr) { watered = true; soil_update_sprite(); }
    inventory_remove("sprinkler", 1);
    if (inventory_get_amount("sprinkler") <= 0) _p.selected_sprinkler = false;
    audio_play_sound(snd_water_can, 0, false, 0.5);
    if (!global.prep.sprinkler_said && ch2_active() && global.ch2.planted_watered && sprinkler_uncovered() == 0) {
        global.prep.sprinkler_said = true;
        ch2_diary_new();
        dialog_seq_start([forest_page("max", ["Вот теперь мои грядки будут поливаться,", "пока я в лесу."])], "");
    }
}
