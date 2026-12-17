// ===== БРОДЯЧАЯ ЛАВКА КОТА МАУ (CREATE) — волшебные приправы для еды (родитель obj_joshua_npc) =====
// Ставит wshop_room_enter (scr_battle): каждый день — в случайном месте леса магии, иногда не появляется вовсе.
// Спрайт spr_mau_stall (tools/characters/mau_v1.py): 0 сидит, 1 машет лапой, 2 показывает баночку, 3 радуется.
npc_name        = "Мау";
npc_speaker     = "Мау:";
npc_portrait    = spr_mau_portrait;
npc_spr_idle    = spr_mau_portrait;      // не рисуется (Draw свой), нужен родителю
npc_spr_talk    = spr_mau_portrait;
first_visit_key = "mau_first_visit_done";
stock_key       = "mau_inventory";
shop_title      = "Лавка Мау";
repeat_line     = "Мяу! Снова нашла меня? Бери приправы, пока я здесь.";
intro_lines     = [["Мау:", "Мяу.", ""]];   // не используется: знакомство — dialog_seq (Step)
shop_items      = wshop_stock();
talk_radius     = 70;
happy_t         = 0;
var _lock = global.control_locked;
event_inherited();
global.control_locked = _lock;
intro_timer = -1;
depth = -y;
