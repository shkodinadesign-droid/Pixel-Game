pixel_output_init();   // флаги чёткого вывода (scr_pixel_output)

if (!variable_global_exists("control_locked")) global.control_locked = false;


walk_speed = 2;
run_dust_t = 0;   // бег (Shift): такт пыли из-под ног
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
selected_sprinkler    = false;   // поливалка изобретателя в руке — ставит obj_sprinkler_ctrl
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
food_med      = false; // последнее — аптечка/снадобье: «Применить», а не «Съесть»


// ===== Новая Макс (tools/village/b47_max_v2.py): действия, радость, сон =====
// Маска столкновений — по ступням (spr_max_idle_down, задана в объекте): широкие позы 64x48 её не меняют.
act      = "";        // "water" / "dig" — идёт действие с инструментом
act_t    = 0;
act_soil = noone;
act_side = 1;         // 1 — грядка справа, -1 — слева
#macro ACT_WORK 14    // кадр, с которого рабочая фаза (эффект на грядке)
#macro ACT_END  38
joy_t    = 0;
is_running = false;   // бежит (Shift) — для рюкзака с ежонком (b80)
#macro JOY_LEN  70
sleep_bed = noone; sleep_room = -1; sleep_x = 0; sleep_y = 0;

/// начать полив / копание: поза по стороне грядки
max_act_start = function(_kind, _soil) {
    act = _kind; act_t = 0; act_soil = _soil;
    var _sx = variable_instance_exists(_soil, "cell_cx") ? _soil.cell_cx : _soil.x;
    var _mx = (bbox_left + bbox_right) * 0.5;
    if (abs(_sx - _mx) < 4) act_side = (direction_facing == "left") ? -1 : 1;
    else act_side = (_sx > _mx) ? 1 : -1;
    if (_kind == "dig") sprite_index = (act_side > 0) ? spr_max_dig_right   : spr_max_dig_left;
    else                sprite_index = (act_side > 0) ? spr_max_water_right : spr_max_water_left;
    image_index = 0; image_speed = 0;
};
/// полить грядку (эффект воды — как раньше)
max_water = function(_s) {
    var _was = _s.watered;
    with (_s) water_cell();
    if (_s.watered && !_was) {
        var _fl = layer_get_id("layer_soil");
        if (_fl == -1) _fl = layer_get_id("Instances_3");
        if (_fl == -1) _fl = layer;
        instance_create_layer(_s.x, _s.y, _fl, obj_water_fx);
    }
};
