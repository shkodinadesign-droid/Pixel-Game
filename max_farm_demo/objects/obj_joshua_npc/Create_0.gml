say_timer = 0;

// ===== Продавец с диалогом и магазином — параметры (по умолчанию Майли, магазин Джошуа) =====
// Наследник (например obj_ivan_npc) задаёт свои значения ДО event_inherited() — здесь ставятся только отсутствующие.
if (!variable_instance_exists(id, "npc_name"))        npc_name        = "Miley";
if (!variable_instance_exists(id, "npc_speaker"))     npc_speaker     = "Майли:";
if (!variable_instance_exists(id, "npc_spr_idle"))    npc_spr_idle    = spr_miley_idle_down;      // стоит лицом, кадр 1 — моргает
if (!variable_instance_exists(id, "npc_spr_talk"))    npc_spr_talk    = spr_miley_talk;           // 4 позы разговора
if (!variable_instance_exists(id, "npc_portrait"))    npc_portrait    = spr_miley_portrait_anim;  // кадры 0/1 — говорит
if (!variable_instance_exists(id, "first_visit_key")) first_visit_key = "miley_first_visit_done";
if (!variable_instance_exists(id, "stock_key"))       stock_key       = "miley_inventory";        // что игрок продал продавцу
if (!variable_instance_exists(id, "shop_title"))      shop_title      = "МАГАЗИН МАЙЛИ";
if (!variable_instance_exists(id, "repeat_line"))     repeat_line     = "Добрый день! Что желаете купить?";
if (!variable_instance_exists(id, "intro_lines")) intro_lines = [
    ["Майли:", "Добро пожаловать в магазин!",          "Для новых посетителей у нас будут скидки!"],
    ["Макс:",  "Добрый день! Рада новому знакомству!", "Хочу тут прикупить у вас новые товары!"],
    ["Майли:", "Посмотрите что у нас есть!",           "У нас большой выбор =)"],
];
// Вызывается, когда Макс снова заговаривает с продавцом (E), перед коротким диалогом — может поменять repeat_line
if (!variable_instance_exists(id, "on_talk")) on_talk = function() {};
// Вызывается после покупки (_item — товар из shop_items, _qty — сколько). Товар с полем recipe — рецепт:
// покупается один раз, в рюкзак не кладётся (наследник сам отмечает изученным и убирает из витрины)
if (!variable_instance_exists(id, "on_buy")) on_buy = function(_item, _qty) {};
if (!variable_instance_exists(id, "talk_radius")) talk_radius = 160;
if (!variable_instance_exists(id, "show_name"))   show_name   = true;  // подпись имени над головой (Draw)   // с какого расстояния E начинает разговор

// Сбросить блокировку при входе в магазин (spawn_controller здесь не стоит)
global.control_locked = false;

if (!variable_global_exists(stock_key)) variable_global_set(stock_key, ds_map_create());

// Автодиалог при первом входе
if (!variable_global_exists(first_visit_key)) variable_global_set(first_visit_key, false);
intro_timer = variable_global_get(first_visit_key) ? -1 : 90; // 1.5 сек задержка после входа

// Состояние диалога/магазина
// 0 = нет диалога
// 1 = фаза 0: Майли приветствует
// 2 = фаза 1: Макс отвечает
// 3 = фаза 2: Майли приглашает
// 4 = меню магазина открыто
shop_state = 0;

// Параметры диалогового окна
dw = 680;
dpad = 14;
dlh = 24;
dh = 50 + 3 * dlh + 50;
dx = 0; // вычисляется в Draw_64
dy = 20;
btn_w = 120;
btn_h = 30;
btn_x1 = -1; btn_y1 = -1; btn_x2 = -1; btn_y2 = -1;   // окно диалога: ставит dialog_draw_simple
_click_prev = false;

// Товары магазина (идентично chest item_defs); наследник может задать свои
if (!variable_instance_exists(id, "shop_items")) shop_items = [
    { id: "coffee_beans",       spr: spr_cofee_icon,           col: make_color_rgb(100,60,20),   name: "К.зерна",      price: 8  },
    { id: "tomato",             spr: spr_tomato_icon,                     col: make_color_rgb(220,60,60),   name: "Томаты",       price: 4  },
    { id: ITEM_POTATO_SEED,     spr: spr_potato_seed_icon,     col: make_color_rgb(220,170,50),  name: "Сем.картоф.",  price: 6  },
    { id: ITEM_SEED,            spr: spr_seed_carrot_icon,     col: make_color_rgb(160,200,80),  name: "Сем.моркови",  price: 5  },
    { id: ITEM_STRAWBERRY_SEED, spr: spr_strawberry_seed_icon, col: make_color_rgb(255,100,120), name: "Сем.клубники", price: 7  },
    { id: "sunflower_seed",     spr: spr_seed,                 col: make_color_rgb(255,210,50),  name: "Сем.подсолн.", price: 10 },
    { id: "apple_sapling",      spr: spr_apple_icon,           col: make_color_rgb(180,60,60),   name: "Саж.яблони",   price: 15 },
    { id: "pear_sapling",       spr: spr_pear_icon,            col: make_color_rgb(180,200,80),  name: "Саж.груши",    price: 15 },
    { id: "milk",               spr: spr_milk_icon,            col: make_color_rgb(240,240,240), name: "Молоко",       price: 4  },
    { id: "sugar",              spr: spr_shugar_icon,          col: make_color_rgb(255,255,200), name: "Сахар",        price: 5  },
    { id: "flour",              spr: spr_flour_icon,           col: make_color_rgb(240,220,180), name: "Мука",         price: 6  },
    { id: "yeast",              spr: spr_yeast_icon,           col: make_color_rgb(200,160,80),  name: "Дрожжи",       price: 4  },
];

// Окно магазина — книга как у ящика хранения (spr_storage_bg 836x470, 1:1): слева товары продавца, справа инвентарь
var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
shop_panel_w = sprite_get_width(spr_storage_bg);
shop_panel_h = sprite_get_height(spr_storage_bg);
shop_panel_x = round((_gw - shop_panel_w) / 2);
shop_panel_y = round((_gh - shop_panel_h) / 2);
shop_left_cx  = shop_panel_x + 236;            // центры страниц (таблички заголовков)
shop_right_cx = shop_panel_x + 606;
shop_title_y  = shop_panel_y + 108;
shop_close_x  = shop_panel_x + 790;            // крестик 30x30
shop_close_y  = shop_panel_y + 14;

// Сетки 4x3 из ячеек 48x48 с шагом 54 (как у ящика)
shop_slot_size = 48;
shop_slot_gap  = 6;
shop_grid_cols = 4;
shop_grid_rows = 3;
shop_grid_x    = shop_left_cx  - 105;
shop_inv_x     = shop_right_cx - 105;
shop_grid_y    = shop_panel_y + 156;

// Нижняя панель каждой страницы: название, ‹ количество ›, кнопка (96x26), сумма
shop_bar_y     = shop_panel_y + 330;

// Выбор количества (покупка)
shop_selected  = -1;
shop_buy_qty   = 1;

// Продажа (правая сторона) — динамически из инвентаря игрока
sell_items    = [];
sell_selected = -1;
sell_qty      = 1;

rebuild_sell_items = function() {
    sell_items    = [];
    sell_selected = -1;
    sell_qty      = 1;
    if (!variable_global_exists("player_inventory")) exit;
    var _key = ds_map_find_first(global.player_inventory);
    repeat(ds_map_size(global.player_inventory)) {
        var _qty = ds_map_find_value(global.player_inventory, _key);
        if (_qty > 0) {
            var _def = storage_get_item_info(_key);   // и блюда с приправой (scr_chapter2 spiced_register)
            if (_def != undefined) {
                var _spr = variable_struct_exists(_def, "icon") ? _def.icon : -1;
                var _nm  = variable_struct_exists(_def, "name") ? _def.name : string(_key);
                var _sp  = variable_struct_exists(_def, "sell_price") ? _def.sell_price : 1;
                array_push(sell_items, { id: _key, spr: _spr, col: make_color_rgb(200,200,180), name: _nm, price: _sp });
            }
        }
        _key = ds_map_find_next(global.player_inventory, _key);
    }
};
