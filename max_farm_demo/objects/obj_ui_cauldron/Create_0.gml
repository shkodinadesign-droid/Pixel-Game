// ===== КОТЕЛОК СОНИ — ОКНО ВАРКИ (CREATE) =====
// Как окно готовки (obj_ui_bakery), только фиолетовое (tools/village/b52_cauldron_ui.py — spr_cook_* перекрашены).
// Слева — котелок, справа — изученный рецепт (стрелки, если рецептов несколько), чек-лист и ячейки ингредиентов:
// щелчок по ячейке — ингредиент летит в котелок; всё внутри — кнопка «Варить» -> свечение и пузырьки -> «Готово!».
// Компоненты списываются, снадобье — в рюкзак. Первое снадобье: окно закрывается, реплика Макс, задание выполнено.
potions_init();
owns_lock = !global.control_locked;
global.control_locked = true;

// изученные рецепты (potion_recipes, scr_chapter2) -> формат окна готовки: ingredients [{item, amount}]
recipes = [];
var _all = potion_recipes();
for (var i = 0; i < array_length(_all); i++) {
    if (!recipe_known(_all[i].id)) continue;
    var _ing = [];
    for (var k = 0; k < array_length(_all[i].needs); k++) array_push(_ing, { item: _all[i].needs[k][0], amount: _all[i].needs[k][1] });
    array_push(recipes, { id: _all[i].id, name: _all[i].name, desc: _all[i].desc, icon: _all[i].icon, src: _all[i], ingredients: _ing });
}
selected_recipe = 0;

// Подложка 629x477 — разметка как у obj_ui_bakery
var gui_w = display_get_gui_width(), gui_h = display_get_gui_height();
panel_w = sprite_get_width(spr_cauldron_bg);
panel_h = sprite_get_height(spr_cauldron_bg);
panel_x = round((gui_w - panel_w) / 2);
panel_y = round((gui_h - panel_h) / 2);
title_x  = panel_x + 164; title_y = panel_y + 57;
close_rx = panel_x + 575; close_cy = panel_y + 46;
frame_x0 = panel_x + 49;  frame_y0 = panel_y + 107;
frame_x1 = panel_x + 235; frame_y1 = panel_y + 394;
frame_cx = (frame_x0 + frame_x1) / 2;
frame_cy = panel_y + 232;
nav_y = panel_y + 76; nav_l_x = panel_x + 276; nav_r_x = panel_x + 560; name_x = panel_x + 324; nav_w = 33; nav_h = 31;
check_x = panel_x + 277; check_y = panel_y + 118; check_dy = 23; check_tx = panel_x + 308;
cell_w = 82; cell_h = 62; cell_step_x = 104; cell_step_y = 89; cells_cols = 3;
cells_x = panel_x + 282; cell_area_y = panel_y + 244;
btn_w = sprite_get_width(spr_cauldron_btn); btn_h = sprite_get_height(spr_cauldron_btn);
btn_x = round(frame_cx - btn_w / 2); btn_y = frame_y1 - btn_h - 28;

// котелок 136x120 по центру рамки; ингредиенты падают в горловину
pot_y   = frame_cy - 70;
mouth_x = frame_cx; mouth_y = pot_y + 28;

pot_items  = [];      // уже в котелке
fly_anims  = [];
splash_anims = [];
bubbles    = [];
hover_cell = -1;
_click_prev = true;
brew_anim = 0;  BREW_LEN = 120;
brew_done = false; brew_done_timer = 0;
made_count = 0;       // сколько сварено за это открытие
