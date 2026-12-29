if (room != rm_mystic_forest || instance_number(obj_mfqwood_quest) > 1) {
    instance_destroy();
    exit;
}
persistent = false;
visible = true;  // Только подсказка. Изображения NPC уже отрисованы декором.
depth = -8500;
forest_episode_init();
mfqwood_init();
mfq_focus = -1;
// Зона ног X/Y, точка подсказки X/Y, подпись.
mfq_spots = [
    [362, 1232, 362, 1152, "Поговорить"],
    [1566, 1328, 1566, 1234, "Поговорить"],
    [1368, 1343, 1368, 1288, "Вглядеться в воду"],
    [2335, 644, 2335, 504, "Осмотреть дверцу"]
];
