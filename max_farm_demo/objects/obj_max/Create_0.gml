
if (!variable_global_exists("control_locked")) global.control_locked = false;


walk_speed = 2;
direction_facing = "down";

// --- звук шагов ---
footstep_timer    = 0;
footstep_interval = game_get_speed(gamespeed_fps) * 0.28;
footstep_sounds   = [snd_footstep_grass_1, snd_footstep_grass_2, snd_footstep_grass_3];
state = "idle";
sit_chair = noone;               // стул, на котором сидит (им управляет obj_chair)
sprite_index = spr_max_idle_down;   // смотрит вниз, на игрока (direction_facing = "down")
image_speed = 0;

hp_max = 100;
hp     = 100;

// --- инструменты и направление ---
selected_tool         = Tool.None;
selected_seed         = "";
selected_shovel       = false;
selected_watering_can = false;
nearest_soil  = noone;            // ближайшая клетка грядки (для хинта)
facing = [0, 1];               // смотрим вниз (x=0, y=1)


// количество морковки теперь в global.player_inventory через inventory_get_amount(ITEM_CARROT)

// === ХОТБАР (листается стрелками/клавишами [ ]) ===
// Инструменты всегда первыми. Остальное добавляется через hotbar_add_item() при первом получении.
hotbar_scroll  = 0;
hotbar_visible = 8;
hotbar_items   = [
    { item: "watering_can", spr: spr_wateringcan, is_seed: false, has_count: false },
    { item: "shovel",       spr: spr_shovel_icon,  is_seed: false, has_count: false },
];

if (!variable_global_exists("input_locked")) global.input_locked = false;

// Уведомление дневника: новое задание
if (!variable_global_exists("diary_has_new"))  global.diary_has_new  = false; // ! появляется только при новом задании
if (!variable_global_exists("diary_was_read")) global.diary_was_read = true;




// «Геройские будни»: еда из хотбара (scr_chapter2 food_eat) — первый щелчок выбирает, второй съедает
selected_food = "";
food_msg_t    = 0;     // «Я не голодна» над панелью
food_ate_t    = 0;     // «+N» после еды
food_ate_txt  = "";
