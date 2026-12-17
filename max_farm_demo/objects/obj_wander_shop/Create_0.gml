// ===== БРОДЯЧАЯ ЛАВКА КОТА ШАФРАНА (CREATE) — волшебные ингредиенты (родитель obj_joshua_npc) =====
// Ставит wshop_room_enter (scr_battle): каждый день — в случайном месте леса магии, иногда не появляется вовсе.
// Спрайт spr_wander_shop (лавка на ножках с котом) — если уже нарисован, иначе временная лавка кодом.
npc_name        = "Шафран";
npc_speaker     = "Шафран:";
npc_portrait    = spr_opt("spr_shafran_portrait");
npc_spr_idle    = spr_bear_portrait;      // не рисуется (Draw свой), нужен родителю
npc_spr_talk    = spr_bear_portrait;
first_visit_key = "shafran_first_visit_done";
stock_key       = "shafran_inventory";
shop_title      = "Бродячая лавка";
repeat_line     = "Мрр. Снова нашла меня? Смотри, пока я здесь.";
intro_lines     = [["Шафран:", "Мрр.", ""]];   // не используется: знакомство — dialog_seq (Step)
shop_items      = wshop_stock();
talk_radius     = 70;
spr_shop        = spr_opt("spr_wander_shop");
var _lock = global.control_locked;
event_inherited();
global.control_locked = _lock;
intro_timer = -1;
depth = -y;
