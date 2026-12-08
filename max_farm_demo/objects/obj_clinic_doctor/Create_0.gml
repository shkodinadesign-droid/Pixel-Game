// ===== ДОКТОР ЗА СТОЙКОЙ ЛЕЧЕБНИЦЫ (CREATE) — магазин: аптечки, травы, рецепты снадобий =====
// Магазин — как у Джо и Майли (родитель obj_joshua_npc). Знакомство — диалог по E (doctor_intro_pages, scr_chapter2),
// в конце сразу открывается витрина. Рецепт покупается один раз (on_buy -> recipe_learn) и пропадает из витрины.
// Спрайты 32x56, начало (16,55) — ступни. Глубину не меняем: он стоит за стойкой (порядок слоя комнаты).
potions_init();
npc_name        = "Доктор Леон";
npc_speaker     = "Доктор:";
npc_portrait    = spr_doctor_portrait_anim;      // в диалоге -> гладкий spr_doctor_face
npc_spr_idle    = spr_doctor_idle_down;          // кадр 1 — моргает
npc_spr_talk    = spr_doctor_talk;               // жесты: лацканы, ладонь, разводит руками, очки
first_visit_key = "doctor_first_visit_done";
stock_key       = "doctor_inventory";
shop_title      = "Аптечная стойка";
repeat_line     = "Здравствуй, Макс. Что подобрать для похода?";
intro_lines     = [["Доктор:", "Здравствуй!", ""]];   // не используется: знакомство — dialog_seq (Step)
shop_items      = doctor_stock();
talk_radius     = 120;
on_talk = function() {
    shop_items = doctor_stock();
    repeat_line = recipe_known("plantain_balm") && !global.potions.first_brew
        ? "Как успехи с котелком? Подорожник, спирт и воск - всё здесь."
        : "Здравствуй, Макс. Что подобрать для похода?";
};
on_buy = function(_item, _qty) {
    if (variable_struct_exists(_item, "recipe")) {
        recipe_learn(_item.recipe);
        shop_items = doctor_stock();
    }
};
var _lock = global.control_locked;    // родитель сбрасывает блокировку (рассчитан на вход в магазин)
event_inherited();
global.control_locked = _lock;
intro_timer = -1;                     // знакомство — только по E
