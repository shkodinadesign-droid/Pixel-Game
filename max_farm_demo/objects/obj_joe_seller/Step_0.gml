// ===== ФЕРМЕР ДЖО — ПРОДАВЕЦ (STEP) =====
// После зелёной тетради: E у Джо — разговор о пещере и Мече героя (один раз), потом снова магазин
forest_episode_init();
cave_talk_ready = global.secret_room_opened && !global.jack_cave_talk_done;
cave_talk_near  = cave_talk_ready && shop_state == 0 && !global.control_locked && instance_exists(obj_max)
               && point_distance(x, y, obj_max.x, obj_max.y) < talk_radius;
if (cave_talk_near && keyboard_check_pressed(ord("E"))) {
    variable_global_set(first_visit_key, true);
    forest_on_dialog_finished("jack_cave_talk");
    exit;
}
// «Геройские будни»: после письма Сони — разговор о новых семенах, потом сразу витрина (один раз; scr_chapter2)
if (ch2_active() && global.ch2.letter_read && !global.ch2.joe_talk_done
&&  shop_state == 0 && !global.control_locked && instance_exists(obj_max)
&&  point_distance(x, y, obj_max.x, obj_max.y) < talk_radius && keyboard_check_pressed(ord("E"))) {
    variable_global_set(first_visit_key, true);
    dialog_seq_start([
        forest_page("jack", ["Привет, Макс! Что сегодня нужно для кухни?"]),
        forest_page("max",  ["Сегодня я за семенами.", "Бабушка написала, что у тебя есть кое-что новое."]),
        forest_page("jack", ["Есть. Посмотри, что тебе пригодится.", "Здесь и для грядок найдётся, и для будущих блюд."]),
        forest_page("max",  ["Тогда начну с небольшой посадки."])
    ], "ch2_joe");
    exit;
}
// Первая встреча: Макс подошла к Джо — он сам начинает разговор
if (shop_state == 0 && !variable_global_get(first_visit_key)
&&  !global.control_locked && instance_exists(obj_max)
&&  point_distance(x, y, obj_max.x + 16, obj_max.y + 48) < 72) {
    shop_state = 1;
    global.control_locked = true;
    variable_global_set(first_visit_key, true);
}
event_inherited();
