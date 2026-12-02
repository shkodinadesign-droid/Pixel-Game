// ===== МЭГГИ ВСТРЕЧАЕТ МАКС (DRAW GUI) =====
// Стандартное окно с портретом Мэгги; как и раньше, ниже середины экрана.

dialog_draw_simple(line1_bold, [line2, line3, line4, line5], "Закрыть", spr_grandma_maggie_portrait, 0, 32, "",
                   round((display_get_gui_height() - DIALOG_H) / 2) + 100);
