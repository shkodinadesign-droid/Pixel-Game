if (mfq_focus < 0 || !mfqwood_free()) exit;
var _spot = mfq_spots[mfq_focus];
var _label = _spot[4];
if (mfq_focus == 3) {
    if (global.mfqwood_stage == 3) _label = "Открыть ключом";
    if (global.mfqwood_stage == 4) _label = "Перечитать записку";
}
draw_hint("[E] " + _label, _spot[2], _spot[3], true);
