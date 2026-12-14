// ===== КОТЕЛОК СОНИ — ОКНО ВАРКИ (CREATE) =====
// Как окно готовки (obj_ui_bakery), только фиолетовое (tools/village/b52_cauldron_ui.py — spr_cook_* перекрашены).
// Слева — котелок, справа — изученный рецепт (стрелки, если рецептов несколько), чек-лист и ячейки ингредиентов:
// щелчок по ячейке — ингредиент летит в котелок; всё внутри — кнопка «Варить» -> свечение и пузырьки -> «Готово!».
// Компоненты списываются, снадобье — в рюкзак. Первое снадобье: окно закрывается, реплика Макс, задание выполнено.
// Наследник obj_ui_herbal (стол травника) ставит herbal = true до event_inherited(): зелёные спрайты, herbal_recipes().
potions_init();
if (!variable_instance_exists(id, "herbal")) herbal = false;
spr_bg     = herbal ? spr_herbal_bg          : spr_cauldron_bg;
spr_btn    = herbal ? spr_herbal_btn         : spr_cauldron_btn;
spr_cell   = herbal ? spr_herbal_cell        : spr_cauldron_cell;
spr_plaque = herbal ? spr_herbal_name_plaque : spr_cauldron_name_plaque;
spr_left   = herbal ? spr_herbal_btn_left    : spr_cauldron_btn_left;
spr_right  = herbal ? spr_herbal_btn_right   : spr_cauldron_btn_right;
spr_pot    = herbal ? spr_herbal_mortar      : spr_cauldron_big;
spr_pot_lit= herbal ? spr_herbal_mortar_lit  : spr_cauldron_big_lit;
ui_title   = herbal ? "Стол травника"        : "Котелок Сони";
ui_verb    = herbal ? "Смешать"              : "Варить";
ui_busy    = herbal ? "Смешиваю..."          : "Варится...";
ui_norec   = herbal ? "Рецептов пока нет - их продаёт доктор." : "Нужен какой-нибудь рецепт.";
ui_where   = herbal ? "Не хватает - мёд и травы у медвежонка,\nрецепты у доктора." : "Не хватает - загляни к доктору.";
ui_ink     = herbal ? make_color_rgb(34, 62, 30)    : make_color_rgb(62, 32, 78);
ui_mid     = herbal ? make_color_rgb(84, 120, 70)   : make_color_rgb(120, 92, 140);
ui_glow    = herbal ? make_color_rgb(150, 230, 110) : make_color_rgb(210, 120, 240);
ui_bub     = herbal ? make_color_rgb(200, 246, 170) : make_color_rgb(240, 180, 250);
ui_bub_dim = herbal ? make_color_rgb(130, 170, 110) : make_color_rgb(170, 120, 180);
ui_dot     = herbal ? make_color_rgb(70, 110, 60)   : make_color_rgb(110, 70, 130);
ui_dot_on  = herbal ? make_color_rgb(140, 210, 100) : make_color_rgb(200, 120, 230);
ui_dot_off = herbal ? make_color_rgb(234, 246, 226) : make_color_rgb(240, 230, 248);
owns_lock = !global.control_locked;
global.control_locked = true;

// изученные рецепты (potion_recipes, scr_chapter2) -> формат окна готовки: ingredients [{item, amount}]
recipes = [];
var _all = herbal ? herbal_recipes() : potion_recipes();
for (var i = 0; i < array_length(_all); i++) {
    if (!recipe_known(_all[i].id)) continue;
    var _ing = [];
    for (var k = 0; k < array_length(_all[i].needs); k++) array_push(_ing, { item: _all[i].needs[k][0], amount: _all[i].needs[k][1] });
    array_push(recipes, { id: _all[i].id, name: _all[i].name, desc: _all[i].desc, icon: _all[i].icon, src: _all[i], ingredients: _ing });
}
selected_recipe = 0;

// Подложка 629x477 — разметка как у obj_ui_bakery
var gui_w = display_get_gui_width(), gui_h = display_get_gui_height();
panel_w = sprite_get_width(spr_bg);
panel_h = sprite_get_height(spr_bg);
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
btn_w = sprite_get_width(spr_btn); btn_h = sprite_get_height(spr_btn);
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
