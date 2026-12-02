// ===== ТОБИ (DRAW GUI) — стандартное окно диалога с говорящим портретом =====
var _ln;
if (state == "talk")      _ln = lines[dlg_i];
else if (state == "note") _ln = note_line;
else exit;

var _talking = ((current_time div 250) mod 2 == 0) ? 0 : 1;
var _toby    = (_ln[0] == "Тоби:");
var _last    = (state == "note") || (dlg_i == array_length(lines) - 1);
dialog_draw_simple(_ln[0], [_ln[1]], _last ? "Хорошо" : "Далее",
                   _toby ? spr_toby_portrait_anim : spr_max_portrait, _toby ? _talking : 0);
