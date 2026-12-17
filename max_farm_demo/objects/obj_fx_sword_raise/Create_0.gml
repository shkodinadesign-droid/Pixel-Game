// ===== МАКС ДОСТАЁТ МЕЧ (CREATE) — всё готово к первой вылазке (scr_chapter2, ch2_step) =====
// Меч героя (spr_item_hero_sword, x2) поднимается над головой Макс и блестит; потом реплики ch2_final_pages().
// Пока идёт диалог, меч остаётся поднятым; закончился — исчезает. Событие диалога "ch2_final" — карточка «в лес».
owns_lock = !global.control_locked;
global.control_locked = true;
t = 0;
RISE = 40;            // кадров подъёма
WAIT = 70;            // после подъёма — реплика
talk = false;
with (obj_max) { direction_facing = "down"; }
audio_play_sound(snd_ui_click, 0, false, 0.7, 0, 1.6);
