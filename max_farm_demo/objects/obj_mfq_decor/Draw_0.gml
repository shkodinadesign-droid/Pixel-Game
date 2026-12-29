// Обычный Draw контроллера. Тень следует за позицией живого персонажа.
if (room != rm_farm) exit;
var _player = instance_find(obj_max, 0);
if (_player == noone) exit;
if (!_player.visible) exit;
if (variable_global_exists("side_view") && global.side_view) exit;
var _sx = pix_x(_player.x) + 16;
var _sy = pix_y(_player.y) + 45;
draw_sprite(spr_mfq_shadow_soft, 0, _sx - 13, _sy - 3);
draw_sprite(spr_mfq_shadow_core, 0, _sx - 12, _sy - 2);
