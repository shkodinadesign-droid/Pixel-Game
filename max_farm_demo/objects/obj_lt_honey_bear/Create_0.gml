// ===== МЕДВЕЖОНОК В МЕДОВОЙ ЛАВКЕ (CREATE) — магазин мёда и трав (родитель obj_joshua_npc, как доктор) =====
// Создаётся лавкой obj_lt_honey_kiosk в её точке (низ лавки). Сам медвежонок нарисован в спрайте лавки, поэтому
// Draw пустой. Знакомство по E (bear_intro_pages, scr_chapter2) -> сразу витрина (bear_stock).
npc_name        = "Медвежонок";
npc_speaker     = "Медвежонок:";
npc_portrait    = spr_bear_portrait;
npc_spr_idle    = spr_bear_portrait;      // не рисуется (Draw пустой), нужен родителю для размеров
npc_spr_talk    = spr_bear_portrait;
first_visit_key = "bear_first_visit_done";
stock_key       = "bear_inventory";
shop_title      = "Медовая лавка";
repeat_line     = "Мёд свежий, травы душистые! Выбирай =)";
intro_lines     = [["Медвежонок:", "Привет!", ""]];   // не используется: знакомство — dialog_seq (Step)
shop_items      = bear_stock();
talk_radius     = 70;
on_talk = function() {
    shop_items = bear_stock();
    repeat_line = herbal_known_any()
        ? "Ну как, получается чай? Мёд свежий, травы душистые!"
        : "Мёд свежий, травы душистые! Выбирай =)";
};
var _lock = global.control_locked;    // родитель сбрасывает блокировку (рассчитан на вход в магазин)
event_inherited();
global.control_locked = _lock;
intro_timer = -1;                     // знакомство — только по E
