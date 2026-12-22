// ===== ВСТРЕЧА (STEP) =====
t++; fade = min(1, fade + 0.06);
if (shake > 0) shake--; if (hurt_t > 0) hurt_t--; if (dmg_t > 0) dmg_t--;
var _ok   = keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);
var _back = keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("Q"));
var _l = keyboard_check_pressed(vk_left), _r = keyboard_check_pressed(vk_right);
var _u = keyboard_check_pressed(vk_up),   _d = keyboard_check_pressed(vk_down);
if (fade < 1) exit;

switch (state) {
    // ---------- текст (вступление, ответы, итоги) ----------
    case "intro":
    case "text":
        msg_shown = min(string_length(msg), msg_shown + 2);
        if (_ok) {
            if (msg_shown < string_length(msg)) { msg_shown = string_length(msg); break; }
            if (after == "menu") { state = "menu"; msg = def.idle[irandom(array_length(def.idle) - 1)]; msg_shown = string_length(msg); }
            else if (after == "enemy") { state = "enemy"; enemy_t = 0; bullets = []; sp_x = (box_x1 + box_x2) / 2; sp_y = (box_y1 + box_y2) / 2; }
            else if (after == "end") finish();
        }
        break;

    // ---------- главное меню ----------
    case "menu":
        if (is_calm()) msg = def.calm_line;
        if (_l) { sel = (sel + 3) mod 4; audio_play_sound(snd_ui_click, 0, false, 0.4); }
        if (_r) { sel = (sel + 1) mod 4; audio_play_sound(snd_ui_click, 0, false, 0.4); }
        if (_ok) {
            audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 1.2);
            sub = 0;
            switch (sel) {
                case 0: state = "talk"; break;
                case 1: state = "sword"; bar_x = 0; bar_dir = 1; bar_done = false; break;
                case 2: if (array_length(battle_bag_items()) == 0) say("В сумке нечего применить.", "menu"); else state = "bag"; break;
                case 3:
                    if (is_calm()) { end_kind = "spare"; inventory_add(def.drop, 1); say(def.spare_line, "end"); }
                    else say(def.name + " ещё не готов уйти.", "enemy");
                    break;
            }
        }
        break;

    // ---------- разговор ----------
    case "talk":
        var _n = array_length(def.talks);
        if (_u) sub = (sub + _n - 1) mod _n;
        if (_d) sub = (sub + 1) mod _n;
        if (_back) { state = "menu"; break; }
        if (_ok) {
            var _o = def.talks[sub];
            if (variable_struct_exists(_o, "food") && _o.food && !battle_spend_food()) { say("Макс: Ой... в сумке нет еды.", "menu"); break; }
            calm = max(0, calm + _o.calm);
            if (_o.calm < 0) shake = 20;
            say("Макс: " + _o.text + "\n" + _o.reply + (is_calm() ? "\n" + def.name + " спокоен. Его можно отпустить." : ""), "enemy");
        }
        break;

    // ---------- сумка ----------
    case "bag":
        var _items = battle_bag_items(), _n2 = array_length(_items);
        if (_n2 == 0) { state = "menu"; break; }
        sub = clamp(sub, 0, _n2 - 1);
        if (_u) sub = (sub + _n2 - 1) mod _n2;
        if (_d) sub = (sub + 1) mod _n2;
        if (_back) { state = "menu"; break; }
        if (_ok) {
            var _id = _items[sub], _h = food_heal(_id);
            var _info = storage_get_item_info(_id), _nm = (_info != undefined) ? _info.name : _id;
            food_eat(_id);
            say("Макс: " + _nm + ". +" + string(_h) + " здоровья.", "enemy");
        }
        break;

    // ---------- меч: полоска, нажать в центре ----------
    case "sword":
        if (_back) { state = "menu"; break; }
        if (!bar_done) {
            bar_x += 0.018 * bar_dir;
            if (bar_x >= 1 || _ok) {
                bar_done = true;
                var _acc = (bar_x >= 1) ? 0 : 1 - abs(bar_x - 0.5) * 2;
                var _base = sword_damage();                             // тот же урон, что на тропе (scr_battle); точность — множитель
                var _dmg = (_acc <= 0.05) ? 0 : max(1, round(_base * (0.4 + _acc)));
                hp = max(0, hp - _dmg);
                dmg_pop = (_dmg > 0) ? "-" + string(_dmg) : "мимо"; dmg_t = 50;
                if (_dmg > 0) { shake = 16; hurt_t = 20; audio_play_sound(snd_rock_land, 0, false, 0.6, 0, 1.4); }
                if (hp <= 0) { end_kind = "fight"; global.coins += def.coins; say(def.fight_line + "\n+" + string(def.coins) + " монет.", "end"); }
                else say((_dmg > 0) ? "Макс взмахнула мечом!" : "Макс промахнулась.", "enemy");
            }
        }
        break;

    // ---------- ход врага: уклониться искоркой ----------
    case "enemy":
        enemy_t++;
        var _sp = 2.6;
        sp_x = clamp(sp_x + (keyboard_check(vk_right) - keyboard_check(vk_left)) * _sp, box_x1 + 6, box_x2 - 6);
        sp_y = clamp(sp_y + (keyboard_check(vk_down) - keyboard_check(vk_up)) * _sp, box_y1 + 6, box_y2 - 6);
        var _rate = is_calm() ? 2 : 1;                          // спокойный враг нападает вполсилы
        if (def.attack == "feathers" && enemy_t mod (14 * _rate) == 0 && enemy_t < ENEMY_LEN - 40)
            array_push(bullets, { x: random_range(box_x1 + 8, box_x2 - 8), y: box_y1 - 4, vx: 0, vy: 1.3, ph: random(100), k: "feather", r: 4 });
        if (def.attack == "acorns" && enemy_t mod (22 * _rate) == 0 && enemy_t < ENEMY_LEN - 40) {
            var _left = choose(true, false);
            array_push(bullets, { x: _left ? box_x1 - 4 : box_x2 + 4, y: random_range(box_y1 + 10, box_y2 - 30), vx: _left ? 2.4 : -2.4, vy: -1.6, ph: 0, k: "acorn", r: 5 });
        }
        for (var i = array_length(bullets) - 1; i >= 0; i--) {
            var _b = bullets[i];
            if (_b.k == "feather") { _b.ph += 0.08; _b.x += sin(_b.ph) * 1.2; _b.y += _b.vy; }
            else { _b.vy += 0.07; _b.x += _b.vx; _b.y += _b.vy; if (_b.y > box_y2 - 6 && _b.vy > 0) _b.vy = -abs(_b.vy) * 0.75; }
            if (_b.y > box_y2 + 10 || _b.x < box_x1 - 20 || _b.x > box_x2 + 20) { array_delete(bullets, i, 1); continue; }
            if (iframes <= 0 && point_distance(_b.x, _b.y, sp_x, sp_y) < _b.r + 3) {
                iframes = 50; array_delete(bullets, i, 1);
                with (obj_max) hp = max(0, hp - other.def.atk);
                audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 0.6);
            }
        }
        if (iframes > 0) iframes--;
        if (instance_exists(obj_max) && obj_max.hp <= 0) { end_kind = "lose"; state = "text"; say("Макс совсем устала и отступила к началу тропы...", "end"); break; }
        if (enemy_t >= ENEMY_LEN) { bullets = []; state = "menu"; msg = is_calm() ? def.calm_line : def.idle[irandom(array_length(def.idle) - 1)]; msg_shown = string_length(msg); }
        break;
}
