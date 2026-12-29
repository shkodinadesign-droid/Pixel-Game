// =====================================================
// СИСТЕМА ХРАНЕНИЯ - КАТЕГОРИИ И ПРЕДМЕТЫ
// =====================================================

/// @func storage_init()
/// @desc Инициализация системы хранения (вызывать в начале игры)
function storage_init() {
    // === КАТЕГОРИИ ===
    global.storage_categories = [
        "vegetables",  // Овощи
        "dairy",       // Молочные продукты
        "eggs",        // Яйца
        "fruits",      // Фрукты
        "grains",      // Зерновые
        "honey"        // Мёд
    ];

    // === НАЗВАНИЯ КАТЕГОРИЙ (для UI) ===
    global.category_names = ds_map_create();
    ds_map_add(global.category_names, "vegetables", "Овощи");
    ds_map_add(global.category_names, "dairy", "Молочные");
    ds_map_add(global.category_names, "eggs", "Яйца");
    ds_map_add(global.category_names, "fruits", "Фрукты");
    ds_map_add(global.category_names, "grains", "Зерновые");
    ds_map_add(global.category_names, "honey", "Мёд");

    // === БАЗА ДАННЫХ ПРЕДМЕТОВ ===
    // Каждый предмет: { name, category, sell_price, icon }
    global.item_database = ds_map_create();

    // --- ОВОЩИ ---
    ds_map_add(global.item_database, "carrot", {
        name: "Морковь",
        category: "vegetables",
        grow_days: 3,
        sell_price: 5,
        icon: spr_carrot_icon
    });
    ds_map_add(global.item_database, "potato", {
        name: "Картофель",
        category: "vegetables",
        grow_days: 4,
        sell_price: 5,
        icon: spr_potato_icon
    });
    ds_map_add(global.item_database, "potato_seed", {
        name: "Семена картофеля",
        category: "vegetables"
    });
    ds_map_add(global.item_database, "tomato_seed", {
        name: "Семена помидоров",
        category: "vegetables",
        icon: spr_tomato_seed_icon
    });
    ds_map_add(global.item_database, "pumpkin_seed", {
        name: "Семена тыквы",
        category: "vegetables",
        icon: spr_pumpkin_seed_icon
    });
    ds_map_add(global.item_database, "onion_seed", {
        name: "Семена лука",
        category: "vegetables",
        icon: spr_onion_seed_icon
    });
    ds_map_add(global.item_database, "pumpkin", {
        name: "Тыква",
        category: "vegetables",
        sell_price: 8,
        icon: spr_pumpkin_icon
    });
    ds_map_add(global.item_database, "sunflower_seed", {
        name: "Семена подсолнуха",
        category: "vegetables"
    });
    ds_map_add(global.item_database, "tomato", {
        name: "Помидор",
        category: "vegetables",
        grow_days: 5,
        icon: spr_tomato_icon,
        sell_price: 3
    });
    ds_map_add(global.item_database, "cabbage", {
        name: "Капуста",
        category: "vegetables",
        grow_days: 6
    });
    ds_map_add(global.item_database, "onion", {
        name: "Лук",
        category: "vegetables",
        grow_days: 3,
        icon: spr_onion_icon
    });

    // --- МОЛОЧНЫЕ ---
    ds_map_add(global.item_database, "milk", {
        name: "Молоко",
        category: "dairy",
        source: "cow",
        icon: spr_milk_icon
    });
    ds_map_add(global.item_database, "cheese", {
        name: "Сыр",
        category: "dairy",
        crafted: true
    });
    ds_map_add(global.item_database, "butter", {
        name: "Масло",
        category: "dairy",
        crafted: true
    });
    ds_map_add(global.item_database, "pepperoni", {
        name: "Колбаса",
        category: "meat",
        sell_price: 6,
        icon: spr_pepperoni_icon
    });

    // --- ЯЙЦА ---
    ds_map_add(global.item_database, "egg", {
        name: "Яйцо",
        category: "eggs",
        source: "chicken",
        icon: spr_egg_icon
    });
    ds_map_add(global.item_database, "golden_egg", {
        name: "Золотое яйцо",
        category: "eggs",
        rare: true
    });

    // --- ФРУКТЫ ---
    ds_map_add(global.item_database, "apple_sapling", {
        name: "Саженец яблони",
        category: "fruits"
    });
    ds_map_add(global.item_database, "pear_sapling", {
        name: "Саженец груши",
        category: "fruits"
    });
    ds_map_add(global.item_database, "apple", {
        name: "Яблоко",
        category: "fruits",
        source: "tree",
        sell_price: 2,
        icon: asset_get_index("spr_apple_icon")
    });
    ds_map_add(global.item_database, "pear", {
        name: "Груша",
        category: "fruits",
        source: "tree",
        sell_price: 2,
        icon: asset_get_index("spr_pear_icon")
    });
    ds_map_add(global.item_database, "peach", {
        name: "Персик",
        category: "fruits",
        source: "tree",
        icon: asset_get_index("spr_peach_icon")
    });
    ds_map_add(global.item_database, "strawberry", {
        name: "Клубника",
        category: "fruits",
        grow_days: 4,
        sell_price: 5,
        icon: spr_straberry_icon
    });
    ds_map_add(global.item_database, "strawberry_seed", {
        name: "Семена клубники",
        category: "fruits"
    });

    // --- ЗЕРНОВЫЕ ---
    ds_map_add(global.item_database, "wheat", {
        name: "Пшеница",
        category: "grains",
        grow_days: 4
    });
    ds_map_add(global.item_database, "corn", {
        name: "Кукуруза",
        category: "grains",
        grow_days: 5
    });
    ds_map_add(global.item_database, "flour", {
        name: "Мука",
        category: "grains",
        crafted: true,
        icon: spr_flour_icon
    });

    // --- ВЫПЕЧКА (ингредиенты) ---
    ds_map_add(global.item_database, "yeast", {
        name: "Дрожжи",
        category: "grains",
        crafted: false,
        icon: spr_yeast_icon
    });
    ds_map_add(global.item_database, "sugar", {
        name: "Сахар",
        category: "grains",
        crafted: false,
        icon: spr_shugar_icon
    });

    // --- КОФЕ ---
    ds_map_add(global.item_database, "coffee_beans", {
        name: "Зерна кофе",
        category: "grains",
        icon: spr_cofee_icon
    });
    ds_map_add(global.item_database, "water", {
        name: "Вода",
        category: "dairy",
        icon: spr_water_bucket
    });
    ds_map_add(global.item_database, "latte", {
        name: "Латте",
        category: "coffee",
        sell_price: 10
    });
    ds_map_add(global.item_database, "americano", {
        name: "Американо",
        category: "coffee",
        sell_price: 10
    });

    // --- МЁД ---
    ds_map_add(global.item_database, "honey", {
        name: "Мёд",
        category: "honey",
        source: "beehive",
        sell_price: 2,
        grow_days: 0,
        icon: spr_honey_icon          // tools/village/b57_honey_herbalist_v1.py
    });

    // --- ВЫПЕЧКА ---
    ds_map_add(global.item_database, "potato_pie", {
        name: "Картофельный пирог",
        category: "baked",
        sell_price: 10,
        grow_days: 0,
        icon: spr_potatoes_pie
    });
    ds_map_add(global.item_database, "carrot_pie", {
        name: "Морковный пирог",
        category: "baked",
        sell_price: 10,
        grow_days: 0,
        icon: spr_carrot_pie
    });
    ds_map_add(global.item_database, "carrot_muffin", {
        name: "Морковный маффин",
        category: "baked",
        sell_price: 10,
        grow_days: 0,
        icon: spr_carrot_muffin_icon
    });
    ds_map_add(global.item_database, "apple_bun", {
        name: "Булочки с яблоками",
        category: "baked",
        sell_price: 10,
        grow_days: 0,
        icon: spr_apple_bun_icon
    });
    ds_map_add(global.item_database, "moon_bun", {          // b98: Лунная булочка (цена — как у яблочной, до балансировки)
        name: "Лунная булочка",
        category: "baked",
        sell_price: 10,
        grow_days: 0,
        icon: spr_mfqwood_bun
    });
    ds_map_add(global.item_database, "pear_bun", {
        name: "Булочки с грушей",
        category: "baked",
        sell_price: 10,
        grow_days: 0,
        icon: asset_get_index("spr_pear_bun_icon")
    });
    ds_map_add(global.item_database, "apple_jam", {
        name: "Варенье яблочное",
        category: "baked",
        sell_price: 10,
        grow_days: 0,
        icon: asset_get_index("spr_apple_jam_icon")
    });
    ds_map_add(global.item_database, "pear_jam", {
        name: "Грушевое варенье",
        category: "baked",
        sell_price: 10,
        grow_days: 0,
        icon: asset_get_index("spr_pear_jam_icon")
    });
    ds_map_add(global.item_database, "pizza", {
        name: "Пицца",
        category: "baked",
        sell_price: 10,
        grow_days: 0,
        icon: spr_pizza_icon
    });

    ds_map_add(global.item_database, "pudding", {
        name: "Пуддинг",
        category: "baked",
        sell_price: 8,
        grow_days: 0,
        col: make_color_rgb(255, 220, 140),
        icon: spr_pudding_icon
    });
    // --- «Геройские будни»: фляга от Мэгги (наполнить у колодца на ферме; иконки временные) ---
    ds_map_add(global.item_database, "flask", {
        name: "Фляга (пустая)",
        category: "other",
        sell_price: 0,
        grow_days: 0,
        icon: spr_flask_icon
    });
    ds_map_add(global.item_database, "flask_water", {
        name: "Фляга с водой",
        category: "other",
        sell_price: 0,
        grow_days: 0,
        icon: spr_flask_water_icon
    });

    // --- Доктор и котелок Сони (scr_chapter2, раздел «снадобья»; иконки автора 12-14 — b56_doctor_icons_v1.py) ---
    // Продажа — дёшево: купить компоненты, сварить и продать не выгодно (сценарий, уточнения для Клода)
    ds_map_add(global.item_database, "medkit",        { name: "Аптечка",              category: "other", sell_price: 5, grow_days: 0, icon: spr_medkit_icon });
    ds_map_add(global.item_database, "plantain_balm", { name: "Снадобье подорожника", category: "other", sell_price: 3, grow_days: 0, icon: spr_plantain_balm_icon });
    ds_map_add(global.item_database, "plantain",      { name: "Подорожник",           category: "other", sell_price: 1, grow_days: 0, icon: spr_plantain_icon });
    ds_map_add(global.item_database, "pharm_alcohol", { name: "Аптечный спирт",       category: "other", sell_price: 1, grow_days: 0, icon: spr_pharm_alcohol_icon });
    ds_map_add(global.item_database, "wax",           { name: "Воск",                 category: "other", sell_price: 1, grow_days: 0, icon: spr_wax_icon });
    // --- Медвежонок (медовая лавка) и стол травника (b55_bear_herbal.py — иконки временные) ---
    ds_map_add(global.item_database, "ivan_chai",     { name: "Иван-чай",             category: "other", sell_price: 1, grow_days: 0, icon: spr_ivan_chai_icon });
    ds_map_add(global.item_database, "ivan_tea",      { name: "Иван-чай с мёдом",     category: "other", sell_price: 3, grow_days: 0, icon: spr_ivan_tea_icon });
    ds_map_add(global.item_database, "honey_balm",    { name: "Медовый бальзам",      category: "other", sell_price: 3, grow_days: 0, icon: spr_honey_balm_icon });
    // --- Лес магии: волшебные ингредиенты (дарят отпущенные враги, кот Мау теперь продаёт приправы; scr_battle) ---
    ds_map_add(global.item_database, "moon_feather",  { name: "Лунное пёрышко",       category: "other", sell_price: 8,  grow_days: 0, icon: spr_opt("spr_moon_feather_icon") });
    ds_map_add(global.item_database, "dew_leaf",      { name: "Росный лист",          category: "other", sell_price: 6,  grow_days: 0, icon: spr_opt("spr_dew_leaf_icon") });
    ds_map_add(global.item_database, "forest_mushroom", { name: "Лесной гриб",       category: "other", sell_price: 6,  grow_days: 0, icon: spr_forest_mushroom_icon });   // приносит ежонок (b86)
    ds_map_add(global.item_database, "kit_pen",       { name: "Домик и загон",        category: "other", sell_price: 0,  grow_days: 0, icon: spr_kit_pen_case_icon });       // набор изобретателя (b86)
    ds_map_add(global.item_database, "dress_plum", { name: "Бальное платье", category: "other", sell_price: 30, grow_days: 0, icon: spr_dress_plum_icon });   // ателье Бамбан (b88)
    ds_map_add(global.item_database, "dress_sky", { name: "Небесное платье", category: "other", sell_price: 22, grow_days: 0, icon: spr_dress_sky_icon });   // ателье Бамбан (b88)
    ds_map_add(global.item_database, "dress_meadow", { name: "Луговое платье", category: "other", sell_price: 22, grow_days: 0, icon: spr_dress_meadow_icon });   // ателье Бамбан (b88)
    ds_map_add(global.item_database, "cloak_forest", { name: "Лесной плащ", category: "other", sell_price: 27, grow_days: 0, icon: spr_cloak_forest_icon });   // ателье Бамбан (b88)
    ds_map_add(global.item_database, "glow_mushroom", { name: "Светящийся гриб",      category: "other", sell_price: 10, grow_days: 0, icon: spr_opt("spr_glow_mushroom_icon") });
    ds_map_add(global.item_database, "ruby",          { name: "Рубинчик",             category: "other", sell_price: 15, grow_days: 0, icon: spr_ruby_icon });   // из Гилберта, для крафта
    ds_map_add(global.item_database, "amber",         { name: "Янтарь",               category: "other", sell_price: 12, grow_days: 0, icon: spr_amber_icon });  // ямки Предлесья (b97)
    ds_map_add(global.item_database, "spice_lavender", { name: "Лунная лаванда",  category: "other", sell_price: 3, grow_days: 0, icon: spr_spice_lavender_icon });   // приправы кота Мау
    ds_map_add(global.item_database, "spice_ginger",   { name: "Золотой имбирь",  category: "other", sell_price: 5, grow_days: 0, icon: spr_spice_ginger_icon });
    ds_map_add(global.item_database, "spice_pepper",   { name: "Драконий перчик", category: "other", sell_price: 7, grow_days: 0, icon: spr_spice_pepper_icon });
    ds_map_add(global.item_database, "star_pollen",   { name: "Звёздная пыльца",      category: "other", sell_price: 12, grow_days: 0, icon: spr_opt("spr_star_pollen_icon") });
    ds_map_add(global.item_database, "sprinkler",     { name: "Дождик номер один",    category: "other", sell_price: 10, grow_days: 0, icon: spr_sprinkler_icon });   // поливалка изобретателя

    // === ХРАНИЛИЩЕ САРАЯ (по категориям) ===
    global.barn_storage = ds_map_create();
    for (var i = 0; i < array_length(global.storage_categories); i++) {
        var cat = global.storage_categories[i];
        ds_map_add(global.barn_storage, cat, ds_map_create());
    }

    // === ВАЛЮТА ===
    global.coins = 20;

    // === ВИТРИНА ===
    global.vitrina_items  = ds_map_create(); // item_id → {amount, price}
    global.coins_pending  = 0;              // монеты с витрины, ещё не собранные

    // === ИНВЕНТАРЬ ИГРОКА ===
    global.player_inventory = ds_map_create();
    // Семена лежат в сарае (chest_inventory) — игрок берёт их оттуда

    // === ИНВЕНТАРЬ МАЙЛИ (товары, проданные ей игроком) ===
    global.miley_inventory = ds_map_create();

    // === ХРАНИЛИЩЕ ЯЩИКА ===
    global.chest_inventory = ds_map_create();
    ds_map_set(global.chest_inventory, ITEM_SEED,            4);
    ds_map_set(global.chest_inventory, "potato",             3);
    ds_map_set(global.chest_inventory, "tomato",             2);   // для первой пиццы (заказ Тоби, день 2)
    ds_map_set(global.chest_inventory, "coffee_beans",       3);
    ds_map_set(global.chest_inventory, ITEM_POTATO_SEED,     5);
    ds_map_set(global.chest_inventory, ITEM_STRAWBERRY_SEED, 5);

    // === ХРАНИЛИЩЕ ХОЛОДИЛЬНИКА ===
    global.fridge_storage = ds_map_create();
    ds_map_set(global.fridge_storage, "milk",  2);
    ds_map_set(global.fridge_storage, "egg",   3);
    ds_map_set(global.fridge_storage, "flour", 2);
    ds_map_set(global.fridge_storage, "yeast", 2);
    ds_map_set(global.fridge_storage, "sugar", 2);

    show_debug_message("Storage system initialized!");
}

/// @func storage_add_to_barn(item_id, amount)
/// @desc Добавить предмет в сарай
function storage_add_to_barn(item_id, amount) {
    var item_data = ds_map_find_value(global.item_database, item_id);
    if (item_data == undefined) {
        show_debug_message("ERROR: Item not found: " + item_id);
        return false;
    }

    var category = item_data.category;
    var cat_storage = ds_map_find_value(global.barn_storage, category);

    var current = ds_map_find_value(cat_storage, item_id);
    if (current == undefined) current = 0;

    ds_map_set(cat_storage, item_id, current + amount);
    show_debug_message("Added " + string(amount) + " " + item_id + " to barn (" + category + ")");
    return true;
}

/// @func storage_remove_from_barn(item_id, amount)
/// @desc Забрать предмет из сарая
function storage_remove_from_barn(item_id, amount) {
    var item_data = ds_map_find_value(global.item_database, item_id);
    if (item_data == undefined) return false;

    var category = item_data.category;
    var cat_storage = ds_map_find_value(global.barn_storage, category);

    var current = ds_map_find_value(cat_storage, item_id);
    if (current == undefined || current < amount) return false;

    ds_map_set(cat_storage, item_id, current - amount);
    show_debug_message("Removed " + string(amount) + " " + item_id + " from barn");
    return true;
}

/// @func storage_get_barn_amount(item_id)
/// @desc Получить количество предмета в сарае
function storage_get_barn_amount(item_id) {
    var item_data = ds_map_find_value(global.item_database, item_id);
    if (item_data == undefined) return 0;

    var category = item_data.category;
    var cat_storage = ds_map_find_value(global.barn_storage, category);

    var current = ds_map_find_value(cat_storage, item_id);
    return (current == undefined) ? 0 : current;
}

/// @func storage_get_category_items(category)
/// @desc Получить все предметы категории в сарае (возвращает массив {id, amount})
function storage_get_category_items(category) {
    var result = [];
    var cat_storage = ds_map_find_value(global.barn_storage, category);
    if (cat_storage == undefined) return result;

    var key = ds_map_find_first(cat_storage);
    while (key != undefined) {
        var amount = ds_map_find_value(cat_storage, key);
        if (amount > 0) {
            array_push(result, { item_id: key, amount: amount });
        }
        key = ds_map_find_next(cat_storage, key);
    }
    return result;
}

/// @func storage_get_item_info(item_id)
/// @desc Получить информацию о предмете
function storage_get_item_info(item_id) {
    if (item_is_spiced(item_id)) spiced_register(item_id);   // блюдо с приправой (scr_chapter2)
    return ds_map_find_value(global.item_database, item_id);
}

/// @func storage_get_category_name(category)
/// @desc Получить название категории на русском
function storage_get_category_name(category) {
    return ds_map_find_value(global.category_names, category);
}

/// @func inventory_add(item_id, amount)
/// @desc Добавить предмет в инвентарь игрока (и в хотбар при первом получении)
function inventory_add(item_id, amount) {
    if (item_is_spiced(item_id)) spiced_register(item_id);   // блюдо с приправой — запись в базе предметов
    var current = ds_map_find_value(global.player_inventory, item_id);
    if (current == undefined) {
        current = 0;
        hotbar_add_item(item_id); // первый раз — добавить в панель
    }
    ds_map_set(global.player_inventory, item_id, current + amount);
    return true;
}

/// @desc Добавить предмет в хотбар Макса (если ещё не там)
function hotbar_add_item(item_id) {
    if (!instance_exists(obj_max)) return;
    var _max = obj_max;
    // Проверяем — вдруг уже есть
    for (var _i = 0; _i < array_length(_max.hotbar_items); _i++) {
        if (_max.hotbar_items[_i].item == item_id) return;
    }
    // Определяем спрайт и флаг семени
    var _spr     = -1;
    var _is_seed = false;
    switch (spiced_base(item_id)) {   // блюдо с приправой — иконка самого блюда (+ искорка в хотбаре)
        case ITEM_CARROT:          _spr = spr_carrot_icon;          break;
        case ITEM_POTATO:          _spr = spr_potato_icon;          break;
        case ITEM_STRAWBERRY:      _spr = spr_straberry_icon;       break;
        case ITEM_APPLE:           _spr = spr_apple_icon;           break;
        case ITEM_PEAR:            _spr = spr_pear_icon;            break;
        case ITEM_SEED:            _spr = spr_seed_carrot_icon;     _is_seed = true; break;
        case ITEM_POTATO_SEED:     _spr = spr_potato_seed_icon;     _is_seed = true; break;
        case ITEM_STRAWBERRY_SEED: _spr = spr_strawberry_seed_icon; _is_seed = true; break;
        case "sunflower_seed":     _spr = spr_seed;                 _is_seed = true; break;
        case "apple_sapling":      _spr = spr_apple_icon;           _is_seed = true; break;
        case "pear_sapling":       _spr = spr_pear_icon;            _is_seed = true; break;
        case "coffee_beans":       _spr = spr_cofee_icon;  break;
        case "milk":               _spr = spr_milk_icon;   break;
        case "sugar":              _spr = spr_shugar_icon; break;
        case "flour":              _spr = spr_flour_icon;  break;
        case "yeast":              _spr = spr_yeast_icon;  break;
        case "water":              _spr = spr_water_bucket;  break;
        case "egg":                _spr = spr_egg_icon;      break;
        case "pepperoni":          _spr = spr_pepperoni_icon; break;
        case "tomato":             _spr = spr_tomato_icon;    break;
        case "pumpkin":            _spr = spr_pumpkin_icon;   break;
        case "onion":              _spr = spr_onion_icon;     break;
        case "tomato_seed":        _spr = spr_tomato_seed_icon;  _is_seed = true; break;
        case "pumpkin_seed":       _spr = spr_pumpkin_seed_icon; _is_seed = true; break;
        case "onion_seed":         _spr = spr_onion_seed_icon;   _is_seed = true; break;
        case "cheese":             _spr = -1; break;   // иконок пока нет
        case "butter":             _spr = -1; break;
        case "pudding":            _spr = spr_pudding_icon;       break;
        // готовые блюда — их можно съесть (два щелчка по ячейке, scr_chapter2 food_eat)
        case "potato_pie":         _spr = spr_potatoes_pie;       break;
        case "carrot_pie":         _spr = spr_carrot_pie;         break;
        case "carrot_muffin":      _spr = spr_carrot_muffin_icon; break;
        case "apple_bun":          _spr = spr_apple_bun_icon;     break;
        case "moon_bun":           _spr = spr_mfqwood_bun;        break;   // b98
        case "pizza":              _spr = spr_pizza_icon;         break;
        case "pear_bun":           _spr = -1; break;   // иконок пока нет
        case "apple_jam":          _spr = -1; break;
        case "pear_jam":           _spr = -1; break;
        case "flask":              _spr = spr_flask_icon;         break;
        case "flask_water":        _spr = spr_flask_water_icon;   break;
        // доктор и котелок: аптечка и снадобье применяются двумя щелчками, как еда
        case "medkit":             _spr = spr_medkit_icon;        break;
        case "plantain_balm":      _spr = spr_plantain_balm_icon; break;
        case "plantain":           _spr = spr_plantain_icon;      break;
        case "pharm_alcohol":      _spr = spr_pharm_alcohol_icon; break;
        case "wax":                _spr = spr_wax_icon;           break;
        case "sprinkler":          _spr = spr_sprinkler_icon;     break;   // поливалка: выбрать и поставить у грядок (scr_chapter2)
        case "honey":              _spr = spr_honey_icon;         break;   // медвежонок и стол травника
        case "ivan_chai":          _spr = spr_ivan_chai_icon;     break;
        case "ivan_tea":           _spr = spr_ivan_tea_icon;      break;
        case "honey_balm":         _spr = spr_honey_balm_icon;    break;
        case "moon_feather":       _spr = spr_opt("spr_moon_feather_icon");  break;   // волшебные ингредиенты (scr_battle)
        case "dew_leaf":           _spr = spr_opt("spr_dew_leaf_icon");      break;
        case "glow_mushroom":      _spr = spr_opt("spr_glow_mushroom_icon"); break;
        case "dress_plum": _spr = spr_dress_plum_icon; break;   // ателье Бамбан (b88)
        case "dress_sky": _spr = spr_dress_sky_icon; break;   // ателье Бамбан (b88)
        case "dress_meadow": _spr = spr_dress_meadow_icon; break;   // ателье Бамбан (b88)
        case "cloak_forest": _spr = spr_cloak_forest_icon; break;   // ателье Бамбан (b88)
        case "forest_mushroom":    _spr = spr_forest_mushroom_icon;          break;   // приносит ежонок (b86)
        case "kit_pen":            _spr = spr_kit_pen_case_icon;             break;   // набор «Домик и загон» (b86)
        case "star_pollen":        _spr = spr_opt("spr_star_pollen_icon");   break;
        case "ruby":               _spr = spr_ruby_icon;                     break;   // рубинчик (Гилберт)
        case "amber":              _spr = spr_amber_icon;                    break;   // янтарь (ямки Предлесья, b97)
        case "spice_lavender":     _spr = spr_spice_lavender_icon;           break;   // приправы кота Мау
        case "spice_ginger":       _spr = spr_spice_ginger_icon;             break;
        case "spice_pepper":       _spr = spr_spice_pepper_icon;             break;
        default: return; // неизвестный предмет — не добавляем
    }
    array_push(_max.hotbar_items, { item: item_id, spr: _spr, is_seed: _is_seed, has_count: true });
}

/// @func inventory_remove(item_id, amount)
/// @desc Убрать предмет из инвентаря игрока; при 0 — удалить из инвентаря и хотбара
function inventory_remove(item_id, amount) {
    var current = ds_map_find_value(global.player_inventory, item_id);
    if (current == undefined || current < amount) return false;
    var new_amount = current - amount;
    if (new_amount <= 0) {
        ds_map_delete(global.player_inventory, item_id);
        hotbar_remove_item(item_id);
    } else {
        ds_map_set(global.player_inventory, item_id, new_amount);
    }
    return true;
}

/// @desc Убрать предмет из хотбара Макса (когда кончился)
function hotbar_remove_item(item_id) {
    if (!instance_exists(obj_max)) return;
    var _max  = obj_max;
    var _arr  = _max.hotbar_items;
    var _len  = array_length(_arr);
    for (var _i = 0; _i < _len; _i++) {
        if (_arr[_i].item == item_id) {
            array_delete(_arr, _i, 1);
            // Сдвигаем скролл если нужно
            var _new_total = array_length(_arr);
            var _max_scroll = max(0, _new_total - _max.hotbar_visible);
            _max.hotbar_scroll = min(_max.hotbar_scroll, _max_scroll);
            return;
        }
    }
}

/// @func inventory_get_amount(item_id)
/// @desc Получить количество предмета в инвентаре
function inventory_get_amount(item_id) {
    var current = ds_map_find_value(global.player_inventory, item_id);
    return (current == undefined) ? 0 : current;
}

/// @func chest_add(item_id, amount)
function chest_add(item_id, amount) {
    var current = ds_map_find_value(global.chest_inventory, item_id);
    if (current == undefined) current = 0;
    ds_map_set(global.chest_inventory, item_id, current + amount);
    return true;
}

/// @func chest_remove(item_id, amount)
function chest_remove(item_id, amount) {
    var current = ds_map_find_value(global.chest_inventory, item_id);
    if (current == undefined || current < amount) return false;
    ds_map_set(global.chest_inventory, item_id, current - amount);
    return true;
}

/// @func chest_get_amount(item_id)
function chest_get_amount(item_id) {
    var current = ds_map_find_value(global.chest_inventory, item_id);
    return (current == undefined) ? 0 : current;
}

/// @func inventory_transfer_to_barn(item_id, amount)
/// @desc Переложить предмет из инвентаря в сарай
function inventory_transfer_to_barn(item_id, amount) {
    if (inventory_remove(item_id, amount)) {
        storage_add_to_barn(item_id, amount);
        return true;
    }
    return false;
}

// =====================================================
// СИСТЕМА ВИТРИНЫ
// =====================================================

/// @func vitrina_add(item_id, amount)
/// @desc Переместить предмет из инвентаря на витрину
function vitrina_add(item_id, amount) {
    if (!inventory_remove(item_id, amount)) return false;

    var _item_info  = storage_get_item_info(item_id);
    var _price      = (_item_info != undefined && variable_struct_exists(_item_info, "sell_price"))
                      ? _item_info.sell_price : 10;

    var _existing = ds_map_find_value(global.vitrina_items, item_id);
    if (_existing == undefined) {
        ds_map_add(global.vitrina_items, item_id, { amount: amount, price: _price });
    } else {
        _existing.amount += amount;
        ds_map_set(global.vitrina_items, item_id, _existing);
    }
    show_debug_message("Витрина: выставлено " + string(amount) + " " + item_id);
    return true;
}

/// @func vitrina_get_amount(item_id)
/// @desc Получить количество предмета на витрине
function vitrina_get_amount(item_id) {
    var _entry = ds_map_find_value(global.vitrina_items, item_id);
    return (_entry == undefined) ? 0 : _entry.amount;
}

/// @func vitrina_collect_coins()
/// @desc Перенести ожидающие монеты витрины в общий кошелёк
function vitrina_collect_coins() {
    global.coins += global.coins_pending;
    global.coins_pending = 0;
}

/// @func vitrina_sell_all()
/// @desc Конец дня: продать всё с витрины → coins_pending, очистить витрину
function vitrina_sell_all() {
    var _key = ds_map_find_first(global.vitrina_items);
    while (_key != undefined) {
        var _entry = ds_map_find_value(global.vitrina_items, _key);
        global.coins_pending += _entry.amount * _entry.price;
        _key = ds_map_find_next(global.vitrina_items, _key);
    }
    ds_map_clear(global.vitrina_items);
    show_debug_message("Витрина продала всё. Ожидает монет: " + string(global.coins_pending));
}

// =====================================================
// ХОЛОДИЛЬНИК
// =====================================================

/// @func fridge_add(item_id, amount)
function fridge_add(item_id, amount) {
    var current = ds_map_find_value(global.fridge_storage, item_id);
    if (current == undefined) current = 0;
    ds_map_set(global.fridge_storage, item_id, current + amount);
    return true;
}

/// @func fridge_remove(item_id, amount)
function fridge_remove(item_id, amount) {
    var current = ds_map_find_value(global.fridge_storage, item_id);
    if (current == undefined || current < amount) return false;
    ds_map_set(global.fridge_storage, item_id, current - amount);
    return true;
}

/// @func fridge_get_amount(item_id)
function fridge_get_amount(item_id) {
    var current = ds_map_find_value(global.fridge_storage, item_id);
    return (current == undefined) ? 0 : current;
}
