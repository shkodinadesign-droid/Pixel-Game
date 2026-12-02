// ===== ДЖАСТИН (ДЕНЬ 2) (DRAW GUI) =====
// Стандартное окно: размеры, переносы текста и кнопка — в scr_dialog_draw_bg (dialog_draw_simple).

dialog_draw_simple(speaker, [line1, line2, line3, line4], btn_label,
                   (speaker == "Джастин:") ? spr_justin_portrait : -1);
