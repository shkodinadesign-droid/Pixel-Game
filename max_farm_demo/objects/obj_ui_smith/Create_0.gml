// ===== КУЗНЕЦ — ОКНО УСЛУГИ «ПЕРВОЕ УЛУЧШЕНИЕ МЕЧА ГЕРОЯ» (CREATE) =====
// Открывается после разговора с кузнецом (событие smith_intro, scr_chapter2). Видны цена и изменение характеристик
// (sword_stats). «Улучшить» — монеты списываются один раз, короткая работа кузнеца, меч возвращается улучшенным
// (global.prep.sword_level = 1, второй меч не выдаётся). Денег мало — кузнец: «зайдёшь, когда накопишь».
prep_init();
owns_lock = !global.control_locked;
global.control_locked = true;
pw = 460; ph = 280;
px = round((display_get_gui_width()  - pw) / 2);
py = round((display_get_gui_height() - ph) / 2);
bw = 96; bh = 26;
b1x = px + pw / 2 - bw - 12; b2x = px + pw / 2 + 12; by = py + ph - 46;   // «Улучшить», «Позже»
work_t = 0; WORK_LEN = 100;        // анимация работы
_click_prev = true;
