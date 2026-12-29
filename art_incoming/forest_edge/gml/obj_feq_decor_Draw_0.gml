// Обычный Draw. У каждого кадра своя точка на земле, не проигрывать по времени.
for (var _i = 0; _i < array_length(feq_contacts); ++_i) {
    var _row = feq_contacts[_i];
    var _who = instance_nearest(_row[1], _row[2], _row[0]);
    if (_who == noone) continue;
    if (!_who.visible || _who.image_alpha <= 0) continue;
    if (abs(_who.x - _row[1]) > 0.5 || abs(_who.y - _row[2]) > 0.5) continue;
    draw_sprite_ext(spr_feq_contact, _row[3], _row[4], _row[5], 1, 1, 0, c_white, _who.image_alpha);
}
