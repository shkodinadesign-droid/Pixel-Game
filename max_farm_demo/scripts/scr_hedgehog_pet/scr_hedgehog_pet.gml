// ===== РЮКЗАК ЛЕСНИКА, ЁЖИК-ПИТОМЕЦ И ГРИБНИЦА (b80, 12-29, ТЗ «рюкзак, ёжик и грибница») =====
// Рюкзак — снаряжение (global.hhp.backpack), не предмет инвентаря: не продаётся, не занимает ячейку.
// Первый лесной друг (MZ_FRIEND_ID) — global.mz.friend: none -> peek (у двери хижины) / waiting (у фонаря)
// -> carried (в рюкзаке у Макс) -> homed (живёт на ферме). Старое "tamed" (до b80) считается homed.
// Грибница — global.hhp: bed_made, bed_state empty/growing/ready, bed_day_start, bed_day_ready.
// Рост — только в day_start_new (hhp_new_day). Сохранений на диск нет: всё в global, поля простые — для будущих сейвов.

#macro HH_BED_X        322     // грибница: в тени дерева слева от дома, над скамейкой (центр грядки)
#macro HH_BED_Y        186
#macro HH_BED_DAYS     1       // рост: до следующего игрового утра (баланс — здесь)
#macro HH_SCENE_R      150     // домашняя сцена — когда Макс подошла к крыльцу ближе этого
#macro HH_SLEEP_HOUR   20      // с этого часа ёжик спит в тёплом уголке (до утра)
#macro HH_TRIP_OUT     13      // после обеда убегает в лес за грибами (b86)
#macro HH_TRIP_BACK    17      // в 17:00 возвращается с грибами
#macro HH_GIFT_SMALL   1       // грибов за поход без домика
#macro HH_GIFT_HOUSE   3       // в домике
#macro HH_STASH_DAYS   3       // грибы у дома копятся максимум за столько дней
#macro HH_PEN_X        650     // домик с загоном (spr_hh_pen_*), левый верх в rm_farm — место проверено у колодца
#macro HH_PEN_Y        574

function hhp_init() {
    if (!variable_global_exists("hhp")) global.hhp = {};
    var _d = { backpack: false, home_scene: false, bed_made: false, bed_state: "empty", bed_day_start: -1, bed_day_ready: -1,
                house_built: false, trip_day: -1, trip_done: true, stash: 0 };   // b86: домик, поход в лес, грибы у дома
    var _k = variable_struct_get_names(_d);
    for (var i = 0; i < array_length(_k); i++)
        if (!variable_struct_exists(global.hhp, _k[i])) global.hhp[$ _k[i]] = _d[$ _k[i]];
}
function backpack_owned() { hhp_init(); return global.hhp.backpack; }
function hh_carried()     { mz_init(); return global.mz.friend == "carried"; }
function hh_homed()       { mz_init(); return global.mz.friend == "homed"; }
function hh_hour()        { return instance_exists(obj_day_controller) ? obj_day_controller.hour : 12; }
function hh_sleep_time()  { var _h = hh_hour(); return _h >= HH_SLEEP_HOUR || _h < 6; }
function hh_gift()        { hhp_init(); return global.hhp.house_built ? HH_GIFT_HOUSE : HH_GIFT_SMALL; }
/// Поход в лес завершился (17:00 или уже новый день) — грибы у дома. Считается лениво, где бы ни была Макс.
function hh_trip_update() {
    hhp_init();
    if (!hh_homed() || global.hhp.trip_done || global.hhp.trip_day < 0) return;
    if (battle_day() > global.hhp.trip_day || hh_hour() >= HH_TRIP_BACK) {
        global.hhp.trip_done = true;
        global.hhp.stash = min(global.hhp.stash + hh_gift(), hh_gift() * HH_STASH_DAYS);
    }
}
/// Ежонок сейчас в лесу (13:00-17:00 сегодняшнего похода)
function hh_away() {
    hhp_init(); hh_trip_update();
    return hh_homed() && !global.hhp.trip_done && global.hhp.trip_day == battle_day() && hh_hour() >= HH_TRIP_OUT;
}
/// Где лежат принесённые грибы: в загоне у калитки / у крыльца
function hh_stash_x() { return global.hhp.house_built ? HH_PEN_X + 50 : MZ_FRIEND_FARM_X; }        // у крыльца — ниже, чтобы E не перехватывал почтовый ящик (радиус 48)
function hh_stash_y() { return global.hhp.house_built ? HH_PEN_Y + 118 : MZ_FRIEND_FARM_Y + 18; }

/// Лесник отдаёт походный рюкзачок (один раз): радость Макс и иконка над ней
function hhp_give_backpack() {
    hhp_init();
    if (global.hhp.backpack) return;
    global.hhp.backpack = true;
    max_joy();
    var _s = instance_create_depth(0, 0, -9000, obj_hh_scene);
    with (_s) scene_init("gift");
    audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.6);
}

// ---------- лесник ----------
function forester_backpack_pages() {
    return [
        forester_page(["Постой-ка, чуть не забыл.", "У меня тут старенький походный рюкзачок.", "Ему в лесу будет полезнее, чем на моей полке."], 4, 1),
        forest_page("max", ["Ой, какой милый! Спасибо!", "Что в него складывать?"]),
        forester_page(["Что угодно лёгкое. А если в лесу встретишь", "маленького друга, сможешь унести его домой.", "Только не сажай туда того, кто сам не хочет."], 0, 1),
        forest_page("max", ["Обещаю!"])
    ];
}

// ---------- ёжик у хижины: разговор и выбор ----------
function hh_ask_pages() {
    return [
        forest_page("hedgehog", ["Ты меня понимаешь?", "А у тебя дома есть тёплый уголок?"], 3),
        forest_page("max",      ["Есть! Хочешь жить у меня на ферме?"]),
        forest_page("hedgehog", ["Там пахнет землёй и грибами?"], 3),
        forest_page("max",      ["Землёй точно. А грибы попробуем вырастить!"]),
        forest_page("hedgehog", ["Тогда беру тебя в друзья. Фыр!"], 3)
    ];
}
/// Ёжик в лесу (obj_mz_friend, не homed): по E
function hh_forest_talk() {
    mz_init();
    if (!forest_voice_on()) { dialog_seq_start([mz_note("", ["Ежонок пищит и шуршит: фыр-фыр-пи!"])], ""); return; }
    if (!variable_struct_exists(global.mz, "agreed") || !global.mz.agreed) { dialog_seq_start(hh_ask_pages(), "hh_choose"); return; }
    dialog_seq_start([forest_page("hedgehog", ["Ну что, идём к тебе? Фыр!"], 3)], "hh_choose");
}

// ---------- ферма: разговоры ёжика ----------
function hh_talk_pages() {
    hhp_init();
    if (global.hhp.bed_state == "ready")   return [forest_page("hedgehog", ["Гриб готов! Светится, как фонарик. Фыр!"], 3)];
    if (global.hhp.bed_state == "growing") return [forest_page("hedgehog", ["Тш-ш... Грибница спит. К утру проснётся", "и вырастит гриб."], 3)];
    if (hh_hour() < HH_TRIP_OUT) return [forest_page("hedgehog", ["После обеда побегу в лес за грибами.", "К пяти вернусь! Фыр!"], 3)];
    var _l = [
        ["Тут у крыльца тепло-тепло. Фыр!"],
        ["Земля у тебя мягкая. Хорошо копается!"],
        ["Кот Кекс сегодня смотрел на меня.", "Я на него тоже смотрел. Долго."],
        ["Если хочешь гриб - посади его в грибнице.", "Я помогу копать!"]
    ];
    return [forest_page("hedgehog", _l[irandom(array_length(_l) - 1)], 3)];
}

// ---------- грибница ----------
/// Новый игровой день (obj_day_controller.day_start_new): growing -> ready, если наступило утро готовности.
/// Готовый гриб ждёт сбора — за пропущенные дни урожай не копится.
function hhp_new_day() {
    hhp_init();
    hh_trip_update();                                            // вчерашний поход — грибы у дома
    if (hh_homed()) { global.hhp.trip_day = battle_day(); global.hhp.trip_done = false; }   // сегодня — снова в лес после обеда
    if (global.hhp.bed_state == "growing" && battle_day() >= global.hhp.bed_day_ready) global.hhp.bed_state = "ready";
}
/// E у грибницы (obj_mycelium) или «Грибница» в меню ёжика
function hhp_bed_interact() {
    hhp_init();
    if (!global.hhp.bed_made) return;
    switch (global.hhp.bed_state) {
        case "empty":
            mz_choice("Грибница", "", ["Вырастить гриб", "Пока нет"], ["hh_bed_plant", ""]);
            break;
        case "growing":
            dialog_seq_start([mz_note("Грибница", ["Под землёй тянутся белые ниточки.", "Гриб будет готов к утру."])], "");
            break;
        case "ready":
            mz_choice("Грибница", "", ["Собрать гриб", "Пока нет"], ["hh_bed_collect", ""]);
            break;
    }
}

/// События ёжика, рюкзака и грибницы; true — обработано (вызывается из mz_on_event)
function hh_on_event(_e) {
    if (string_copy(_e, 1, 3) != "hh_" && _e != "forester_backpack") return false;
    mz_init(); hhp_init();
    switch (_e) {
        case "forester_backpack":                                    // повторный разговор: только рюкзак, снадобье не повторяем
            hhp_give_backpack();
            break;
        case "hh_choose":
            global.mz.agreed = true;
            mz_choice("", "", ["Забрать ёжика с собой", "Я ещё вернусь"], ["hh_take", "hh_later"]);
            break;
        case "hh_later":
            dialog_seq_start([forest_page("hedgehog", ["Я подожду у фонаря. Фыр!"], 3)], "");
            break;
        case "hh_take":
            if (global.mz.friend == "carried" || global.mz.friend == "homed") break;   // уже забран — ничего не дублируем
            if (!global.hhp.backpack) {
                dialog_seq_start([
                    forest_page("max",      ["Ой, а нести-то тебя не в чем...", "Загляну к леснику в Рощу -", "у него был походный рюкзачок!"], 2),
                    forest_page("hedgehog", ["Я подожду у фонаря. Фыр!"], 3)
                ], "");
                break;
            }
            var _f = instance_find(obj_mz_friend, 0);
            if (_f == noone) break;
            var _s = instance_create_depth(0, 0, -9000, obj_hh_scene);
            with (_s) { friend_x = _f.x; friend_y = _f.y; scene_init("pickup"); }
            break;
        case "hh_carried":                                           // ежонок уже в рюкзаке — одна транзакция статуса
            global.mz.friend = "carried";
            if (!array_contains(global.forest_friends, MZ_FRIEND_ID)) array_push(global.forest_friends, MZ_FRIEND_ID);
            break;
        case "hh_home_done":                                         // выпустили на ферме: живёт во дворе
            global.mz.friend = "homed"; global.hhp.home_scene = true;
            if (!global.hhp.bed_made)
                dialog_seq_start([
                    forest_page("hedgehog", ["А я принёс из леса немножко грибницы!", "Давай устроим ей уголок в тени,", "под деревом у дома?"], 3),
                    forest_page("max",      ["Давай! Покажешь, как?"], 1),
                    forest_page("hedgehog", ["Копаем ямку, кладём грибницу - и ждём утра. Фыр!"], 3)
                ], "hh_bed_made");
            break;
        case "hh_bed_made":
            global.hhp.bed_made = true;
            if (!instance_exists(obj_mycelium)) instance_create_depth(HH_BED_X, HH_BED_Y, -HH_BED_Y + 24, obj_mycelium);
            with (obj_mz_friend) farm_goto_bed(240);
            audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.2);
            break;
        case "hh_pet":
            with (obj_mz_friend) pet_start();
            break;
        case "hh_house_build":                                       // поселить ежонка в домик (набор изобретателя)
            if (global.hhp.house_built || inventory_get_amount("kit_pen") < 1) break;
            inventory_remove("kit_pen", 1);
            global.hhp.house_built = true;
            hh_room_start();                                         // загон и место для грибов — сразу
            with (obj_hh_stash) { x = hh_stash_x(); y = hh_stash_y(); }
            with (obj_mz_friend) if (farm) { fstate = "idle"; farm_go(N_PEN, 1.2, "idle"); }
            audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.3);
            dialog_seq_start([
                forest_page("hedgehog", ["Это мне?! Крыша, сено и калитка!"], 3),
                forest_page("max",      ["Твой собственный домик. Нравится?"], 1),
                forest_page("hedgehog", ["Очень! Теперь буду приносить из леса", "больше грибов. Фыр!"], 3)
            ], "");
            break;
        case "hh_take_mushrooms":                                    // забрать грибы у дома ежонка
            hh_trip_update();
            if (global.hhp.stash <= 0) break;
            var _n = global.hhp.stash; global.hhp.stash = 0;         // одна транзакция — повторное E ничего не даст
            inventory_add("forest_mushroom", _n);
            audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.5);
            dialog_seq_start([mz_note("", ["Лесной гриб +" + string(_n)])], "");
            break;
        case "hh_talk":
            if (!global.hhp.bed_made) { hh_on_event("hh_home_done"); break; }   // ежонок из старой версии (tamed): грибница ещё не устроена
            dialog_seq_start(hh_talk_pages(), "");
            break;
        case "hh_bed":
            hhp_bed_interact();
            break;
        case "hh_bed_plant":
            if (global.hhp.bed_state != "empty") break;              // повторное E / двойное нажатие — ничего
            global.hhp.bed_state = "growing";
            global.hhp.bed_day_start = battle_day();
            global.hhp.bed_day_ready = battle_day() + HH_BED_DAYS;
            with (obj_mycelium) plant_fx = 60;
            with (obj_mz_friend) farm_goto_bed(200);
            dialog_seq_start([forest_page("hedgehog", ["Копаю-копаю! Фыр!", "К утру вырастет."], 3)], "");
            break;
        case "hh_bed_collect":
            if (global.hhp.bed_state != "ready") break;              // уже собран — второй раз не начисляем
            global.hhp.bed_state = "empty";
            global.hhp.bed_day_start = -1; global.hhp.bed_day_ready = -1;
            inventory_add("glow_mushroom", 1);
            with (obj_mycelium) plant_fx = 40;
            audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.5);
            dialog_seq_start([mz_note("", ["Светящийся гриб +1"])], "");
            break;
        default:
            return false;
    }
    return true;
}

/// Вход в комнату (из mz_room_start): ферма — домашняя сцена (carried) / грибница
function hh_room_start() {
    hhp_init(); mz_init();
    if (room != rm_farm) return;
    if (global.mz.friend == "carried" && !instance_exists(obj_hh_scene)) {
        var _s = instance_create_depth(0, 0, -9000, obj_hh_scene);
        with (_s) scene_init("release_wait");
    }
    if (global.hhp.bed_made && !instance_exists(obj_mycelium)) instance_create_depth(HH_BED_X, HH_BED_Y, -HH_BED_Y + 24, obj_mycelium);
    if (global.hhp.house_built && !instance_exists(obj_hh_pen)) instance_create_depth(HH_PEN_X, HH_PEN_Y, 0, obj_hh_pen);   // b86
    if (hh_homed() && !instance_exists(obj_hh_stash)) instance_create_depth(hh_stash_x(), hh_stash_y(), 0, obj_hh_stash);
}

/// Журнал: отнести ёжика домой
function hh_quests(_list) {
    mz_init();
    if (global.mz.friend == "carried")
        array_push(_list, { id: "hh_home", text: "Отнести ежонка домой", desc: "Ежонок едет в рюкзаке. Дома, у крыльца, его можно выпустить.", checklist: [], done: false, category: "side" });
}

/// Рюкзак на Макс (obj_max Draw): _front=false — до спрайта Макс (сбоку рюкзак за спиной), true — после.
function hh_draw_backpack(_dx, _dy, _front) {
    if (!backpack_owned()) return;
    var _d = -1, _spr = sprite_index;
    if (_spr == spr_max_idle_down  || _spr == spr_max_walk_down)  _d = 0;
    if (_spr == spr_max_idle_up    || _spr == spr_max_walk_up)    _d = 1;
    if (_spr == spr_max_idle_left  || _spr == spr_max_walk_left)  _d = 2;
    if (_spr == spr_max_idle_right || _spr == spr_max_walk_right) _d = 3;
    if (_d < 0) return;                                           // особые позы (радость, сон, удар...) — без накладки
    var _side = (_d >= 2);
    var _bob = ((_spr == spr_max_idle_down || _spr == spr_max_idle_up || _spr == spr_max_idle_left || _spr == spr_max_idle_right) && image_index >= 1) ? 1 : 0;
    var _fl = variable_instance_exists(id, "max_flip") && max_flip < 0;
    var _x = _fl ? _dx + 32 : _dx, _xs = _fl ? -1 : 1;
    if (_side != _front) draw_sprite_ext(spr_max_backpack, _d, _x, _dy + _bob, _xs, 1, 0, c_white, image_alpha);
    if (_front && hh_carried()) {
        var _run = variable_instance_exists(id, "is_running") && is_running;
        var _hop = _run ? -((current_time div 110) mod 2) : 0;   // при беге подпрыгивает, но не выпадает
        var _blink = (current_time mod 3400) < 150;
        draw_sprite_ext(spr_max_backpack_hh, _d * 2 + (_blink ? 1 : 0), _x, _dy + _bob + _hop, _xs, 1, 0, c_white, image_alpha);
    }
}

/// HUD: «Ежонок в рюкзаке» (obj_max Draw GUI) — не предмет, ячеек не занимает
function hh_draw_status() {
    if (!hh_carried()) return;
    var _gh = display_get_gui_height(), _x = 14, _y = _gh - 118;
    draw_set_alpha(0.85); draw_set_color(make_color_rgb(30, 24, 18));
    draw_roundrect_ext(_x, _y, _x + 196, _y + 40, 8, 8, false);
    draw_set_alpha(1);
    draw_sprite_ext(spr_backpack_icon, 0, _x + 22, _y + 20, 1, 1, 0, c_white, 1);
    draw_sprite_ext(spr_hedgehog, 2, _x + 26, _y + 12, 1, 1, 0, c_white, 1);
    draw_set_font(fnt_ui); draw_set_halign(fa_left); draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(250, 236, 200));
    draw_text(_x + 44, _y + 20, "Ежонок в рюкзаке");
    draw_set_color(c_white); draw_set_valign(fa_top);
}

/// Сердечко (как у лошадок) — примитивами, целыми пикселями
function hh_draw_heart(_x, _y, _a) {
    draw_set_alpha(_a); draw_set_color(make_color_rgb(235, 80, 110));
    _x = round(_x); _y = round(_y);
    draw_rectangle(_x - 3, _y - 2, _x - 1, _y, false); draw_rectangle(_x + 1, _y - 2, _x + 3, _y, false);
    draw_rectangle(_x - 2, _y + 1, _x + 2, _y + 1, false); draw_rectangle(_x - 1, _y + 2, _x + 1, _y + 2, false);
    draw_point(_x, _y + 3);
    draw_set_alpha(1); draw_set_color(c_white);
}
