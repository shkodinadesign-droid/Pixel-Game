// ===== КОТИК — CREATE =====

if (instance_number(obj_kitten) > 1) { instance_destroy(); exit; }

persistent = true;

kitten_name = "Кексик";

// Состояния: "follow", "sit_near", "walk_to_max", "wander", "walking_to_bed", "sleeping", "petting_react"
state    = "wander";
walk_spd = 0.8;

// Блуждание
wander_x     = x;
wander_y     = y;
wander_timer = 0;
wander_dir   = 0;  // текущее направление движения (для плавных поворотов)

// Подстилка — у дома Макса (дверь дома x=496, y=208)
bed_x = 540;
bed_y = 280;

sleep_timer = 400 + irandom(400);

// Гладить
pet_timer   = 0;
heart_alpha = 0;

// Сон
zzz_timer = 0;

// Область блуждания (rm_farm) — только нижняя открытая зона, выше дома/сарая
wander_x1 = 150;
wander_y1 = 400;
wander_x2 = 820;
wander_y2 = 680;

// Сцена с Мэгги — следование и посадка
follow_id    = noone;  // за кем следуем
sit_target_x = -1;
sit_target_y = -1;

// Домашняя рутина — котик НЕ делает room_goto, а телепортируется по координатам
// kitten_room — "логическая" комната котика (независимо от того, где игрок)
kitten_room   = rm_farm;
farm_door_x   = 496;   // дверь дома на ферме (цель ходьбы перед уходом)
farm_door_y   = 240;
house_bed_x   = 271;   // центр кровати в rm_house_inside (obj_bed x=272, y=288, origin bottom-center; дом по центру, b81)
house_bed_y   = 252;
farm_return_x = 540;   // точка появления на ферме утром (у подстилки)
farm_return_y = 280;

_initialized = false;
depth = -bbox_bottom;

// Котёнок появляется только со 2-го дня и только вместе с Мэгги (или после её прихода)
var _kday = instance_exists(obj_day_controller) ? obj_day_controller.day_index : 1;
var _arrived = variable_global_exists("kitten_arrived") && global.kitten_arrived;
var _maggie_scene = variable_global_exists("maggie_day2_started") && global.maggie_day2_started;
if (_kday < 2 || (!_arrived && !_maggie_scene)) {
    instance_destroy();
    exit;
}
