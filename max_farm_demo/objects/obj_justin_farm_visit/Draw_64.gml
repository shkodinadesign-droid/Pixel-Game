// ===== ДЖАСТИН НА ФЕРМЕ (DRAW GUI) — стандартное окно диалога, как у Тоби =====
if (state != "talk") exit;
var _ln = lines[dlg_i];
if (_ln[0] == "~") exit;                                  // пауза — без окна

var _last = (dlg_i == array_length(lines) - 1);
dialog_draw_simple(_ln[0], [_ln[1]], _last ? "Пока!" : "Далее",
                   (_ln[0] == "Джастин:") ? spr_justin_portrait : spr_max_portrait);
