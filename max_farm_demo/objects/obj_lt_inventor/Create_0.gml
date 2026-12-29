// ===== ИЗОБРЕТАТЕЛЬ — В МАСТЕРСКОЙ rm_inventor_workshop с b85 (CREATE) — магазин поливалок (родитель obj_joshua_npc, как доктор) =====
// Знакомство по E (inventor_intro_pages, scr_chapter2) -> сразу витрина. После первой покупки, когда витрина
// закрыта, — совет «Ставь возле грядок». Рядом стоит показательная поливалка и брызгает (Draw).
// Спрайты v2 32x56, начало (16,55) — ступни (tools/characters/inventor_v2.py). У ног — невидимый obj_wall, чтобы Макс не проходила сквозь него.
prep_init();
npc_name        = "Изобретатель";
npc_speaker     = "Изобретатель:";
npc_portrait    = spr_inventor_portrait_anim;
npc_spr_idle    = spr_inventor_idle_down;
npc_spr_talk    = spr_inventor_talk;
first_visit_key = "inventor_first_visit_done";
stock_key       = "inventor_inventory";
shop_title      = "Мастерская";
repeat_line     = "За маленьким дождём пришла? Показываю.";
intro_lines     = [["Изобретатель:", "Здравствуй!", ""]];   // не используется: знакомство — dialog_seq (Step)
shop_items      = inventor_stock();
talk_radius     = 90;
show_name       = false;              // без подписи «Изобретатель» над головой — и так понятно
after_buy       = false;
on_talk = function() {
    shop_items = inventor_stock();
    if (!global.prep.sprinkler_bought)               repeat_line = "За маленьким дождём пришла? Показываю.";
    else if (array_length(global.sprinklers) == 0)   repeat_line = "Главное - поставь так, чтобы вода доставала до грядок.";
    else                                             repeat_line = "Ну что, огород доволен?";
};
on_buy = function(_item, _qty) {
    if (_item.id == "sprinkler" && !global.prep.sprinkler_bought) {
        global.prep.sprinkler_bought = true;
        after_buy = true;
        ch2_diary_new();
    }
};
var _lock = global.control_locked;    // родитель сбрасывает блокировку (рассчитан на вход в магазин)
event_inherited();
global.control_locked = _lock;
intro_timer = -1;                     // знакомство — только по E
if (room != rm_inventor_workshop) {                            // в мастерской он сидит за столом — стол и так препятствие (b85)
    var _w = instance_create_depth(x - 10, y - 6, 0, obj_wall);   // препятствие у ног
    _w.image_xscale = 20 / 32; _w.image_yscale = 8 / 32;
}
