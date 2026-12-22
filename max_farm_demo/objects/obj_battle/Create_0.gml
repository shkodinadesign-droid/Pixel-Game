// ===== ВСТРЕЧА В ЛЕСУ МАГИИ (CREATE) — экран разговора и боя (scr_battle) =====
// Состояния: intro -> menu -> talk / bag / sword -> text -> enemy (уклонение) -> menu ... -> end_spare / end_fight / end_lose.
// Управление: стрелки — выбор и движение искорки, E / Enter / пробел — выбрать, Esc / Q — назад.
global.control_locked = true;
enemy_inst = noone; key = ""; def = undefined; enemy_id = "pufik";
state = "intro"; t = 0; fade = 0;
menu = ["Поговорить", "Меч", "Сумка", "Отпустить"]; sel = 0; sub = 0;
msg = ""; msg_shown = 0; after = "enemy";        // что после текста: "enemy" / "menu" / "end"
hp = 1; hp_max = 1; calm = 0; shake = 0; hurt_t = 0;
// полоска меча
bar_x = 0; bar_dir = 1; bar_done = false; dmg_pop = ""; dmg_t = 0;
// уклонение
box_x1 = 340; box_y1 = 300; box_x2 = 620; box_y2 = 420;
sp_x = 480; sp_y = 360; bullets = []; enemy_t = 0; ENEMY_LEN = 240; iframes = 0;
end_kind = "";
// спрайты (если уже нарисованы), иначе — фигурки кодом
spr_battle = -1; spr_calm = -1; spr_spark = spr_opt("spr_battle_spark"); spr_bg = spr_opt("spr_battle_bg_magic");

setup = function(_id) {
    enemy_id = _id; def = enemy_def(_id);
    hp = def.hp; hp_max = def.hp; calm = 0;
    spr_battle = spr_opt("spr_enemy_" + _id + "_battle");
    spr_calm   = spr_opt("spr_enemy_" + _id + "_battle_calm");
    say(def.intro + (global.battle_tutorial ? "" : "\n(Врага можно успокоить разговором и отпустить.)"), "menu");
    global.battle_tutorial = true;
    audio_play_sound(snd_footstep_grass_2, 0, false, 0.8);
};
say = function(_text, _after) { msg = _text; msg_shown = 0; after = _after; if (state != "intro") state = "text"; };
is_calm = function() { return calm >= def.calm_need; };
max_hp_text = function() { return instance_exists(obj_max) ? string(max(0, round(obj_max.hp))) + "/" + string(obj_max.hp_max) : ""; };
finish = function() {
    if (end_kind == "lose") {
        with (obj_max) hp = max(1, round(hp_max / 2));
        global.next_spawn_tag = undefined;
        global.next_spawn_x = MAGIC_PATH_SPAWN_X; global.next_spawn_y = MAGIC_PATH_SPAWN_Y; global.spawn_facing = "right";
        instance_destroy();
        global.control_locked = true;
        room_goto(rm_magic_path);
        exit;
    }
    battle_mark_cleared(key);
    if (instance_exists(enemy_inst)) with (enemy_inst) instance_destroy();
    global.control_locked = false;
    instance_destroy();
};
