// End Step после штатных проверок сюжета. Не копировать также в обычный Step.
mfq_focus = -1;
if (!mfqwood_free()) exit;
var _x = max_fx(), _y = max_fy();
for (var _i = 0; _i < array_length(mfq_spots); _i++) {
    if (_i == 2 && _y < 1316) continue;
    var _point = mfq_spots[_i];
    if (point_distance(_x, _y, _point[0], _point[1]) <= 40) {
        mfq_focus = _i;
        break;
    }
}
if (mfq_focus >= 0 && keyboard_check_pressed(ord("E"))) {
    mfqwood_talk(mfq_focus);
    mfq_focus = -1;
}
