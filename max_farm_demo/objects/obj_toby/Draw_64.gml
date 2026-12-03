// ===== ТОБИ (DRAW GUI) — стандартное окно диалога с говорящим портретом =====
var _ln;
if (state == "talk")      _ln = lines[dlg_i];
else if (state == "note") _ln = note_line;
else exit;

// Портреты Тоби и Макс подставляются по имени и «говорят» сами (dialog_draw_simple)
var _last = (state == "note") || (dlg_i == array_length(lines) - 1);
dialog_draw_simple(_ln[0], [_ln[1]], _last ? "Хорошо" : "Далее");
