// ===== КОТЕЛОК СОНИ — КНИГА ЗЕЛИЙ (CREATE) =====
// Как вкладка «Инвентарь» дневника (obj_diary), только фиолетовая (tools/village/b53_potion_book.py):
// слева — сетка 5x4 с инвентарём зелий (подорожник, всё купленное у доктора, сваренные снадобья: potion_items),
// справа на белом листе — выбранный предмет; без выбора — изученный рецепт. Под листом — ингредиенты рецепта
// и кнопка «Варить»: на листе кипит котелок -> «Готово!», компоненты списываются, снадобье — в рюкзак.
// Первое снадобье: книга закрывается, реплика Макс, задание «Котелок Сони» выполнено.
potions_init();
owns_lock = !global.control_locked;
global.control_locked = true;
audio_play_sound(snd_book_open, 1, false, 0.6);

// изученные рецепты (potion_recipes, scr_chapter2)
recipes = [];
var _all = potion_recipes();
for (var i = 0; i < array_length(_all); i++) if (recipe_known(_all[i].id)) array_push(recipes, _all[i]);
selected_recipe = 0;

// книга 836x470 по центру — разметка как у obj_diary (пиксели подложки)
var gui_w = display_get_gui_width(), gui_h = display_get_gui_height();
book_w = sprite_get_width(spr_potion_book_bg);
book_h = sprite_get_height(spr_potion_book_bg);
book_x = round((gui_w - book_w) / 2);
book_y = round((gui_h - book_h) / 2);
ui_close = [790, 14];                 // крестик 30x30
ui_title = [236, 108];                // центр таблички
ui_sheet = [455, 98, 750, 283];       // белый лист
ui_low   = [450, 298, 770, 390];      // под листом
ui_inv   = [97, 150, 48, 6];          // сетка 5x4: x, y, ячейка, промежуток
ui_arrows = [126, 326, 391];          // стрелки рецептов (если их несколько): x левой, x правой, y

// под листом: ячейки ингредиентов и кнопка
ing_x = book_x + 462; ing_y = book_y + 304; ing_step = 54;
btn_w = sprite_get_width(spr_potion_btn); btn_h = sprite_get_height(spr_potion_btn);
btn_x = book_x + 660; btn_y = book_y + 315;

selected_item = -1;   // -1 — на листе рецепт
items = [];           // заполняется в Step: [{id, qty}]
bubbles = [];
_click_prev = true;
brew_anim = 0;  BREW_LEN = 120;
brew_done = false; brew_done_timer = 0;
