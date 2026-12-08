// ===== КОТЕЛОК СОНИ — ОКНО ВАРКИ (CREATE) =====
// Открывается у котелка в тайной комнате (obj_secret_potion_table), когда изучен хотя бы один рецепт.
// Слева — изученные рецепты, справа — что нужно (есть / нужно) и кнопка «Сварить». Варка: пузырьки и свечение ~1.5 с,
// потом компоненты списываются и снадобье появляется в рюкзаке. Первое снадобье — задание «Котелок Сони» (scr_chapter2).
potions_init();
owns_lock = !global.control_locked;
global.control_locked = true;
recipes = [];
var _all = potion_recipes();
for (var i = 0; i < array_length(_all); i++) if (recipe_known(_all[i].id)) array_push(recipes, _all[i]);
sel     = 0;
brew_t  = -1;          // >= 0 — идёт варка
BREW_LEN = 90;
msg     = ""; msg_t = 0;
pw = 600; ph = 340;
px = round((display_get_gui_width()  - pw) / 2);
py = round((display_get_gui_height() - ph) / 2);
btn_x = px + 380; btn_y = py + ph - 62; btn_w = 160; btn_h = 34;
close_x = px + pw - 40; close_y = py + 10;
open_delay = 2;
_click_prev = mouse_check_button(mb_left);
bubbles = [];
