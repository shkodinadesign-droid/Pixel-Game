// ===== ТРЕТЬЕ ИСПЫТАНИЕ — ЗАЛ ХРАНИТЕЛЯ (CREATE) — rm_trial3_sword, вид сбоку =====
// Оба исхода сцены с Тишем ведут сюда. Хранитель коротко реагирует (rescued / left), общая часть одинакова,
// Меч героя — один и тот же. Меч — сюжетный предмет "hero_sword" (боевой системы в проекте пока нет).
// Выдача — только после успешного quest_item_add; иначе меч остаётся на алтаре и его можно взять позже.
// Справа — выход наружу, к скалам тайного леса (тот же путь, что и из начала пещеры).
side_room_begin();
T3 = global.trial3;
global.lantern_away = false;
FLOOR_Y  = 470;
KEEPER_X = 660;
ALTAR_X  = 790;
side_solid(0, 0, 960, 80, "stone");
side_solid(0, FLOOR_Y, 960, 540, "floor");

var _from_right = (global.side_spawn == "right");
global.side_spawn = "";
max_side = instance_create_depth(_from_right ? 900 : 40, FLOOR_Y - SIDE_BH, -100, obj_max_side);
if (_from_right) max_side.facing = -1;

keeper_alpha = T3.keeper_talk_seen ? 1 : 0;
talk_phase   = "";             // "talk" — идёт разговор, потом выдача меча
float_t = 0; float_txt = "";
near_keeper = false; near_altar = false;
unlock_wait = 3;
leaving     = false;
light_surf  = -1;
flick       = 0;

/// выдать меч — один раз и только если предмет действительно попал к Макс
give_sword = function() {
    if (T3.sword_received) return;
    quest_item_add("hero_sword");
    if (array_contains(global.quest_items, "hero_sword")) {
        T3.sword_received = true;
        T3.stage = "rewarded";
        float_txt = "Меч героя"; float_t = 110;
        audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 2.2);
        global.diary_has_new = true; global.diary_was_read = false;
    }
};

cave_backdrop_init();
deco = [];
var _bg = make_color_rgb(150, 140, 160);
cave_deco_add(spr_cave_deco_stal_a, 120, 80);
cave_deco_add(spr_cave_deco_root_a, 330, 80);
cave_deco_add(spr_cave_deco_stal_c, 560, 80);
cave_deco_add(spr_cave_deco_moss, 880, 80, -1);
cave_deco_add(spr_cave_deco_pillar, 240, FLOOR_Y, 1, _bg);
cave_deco_add(spr_cave_deco_rune, 860, FLOOR_Y, 1, _bg);
cave_deco_add(spr_cave_deco_crystal_big, 730, FLOOR_Y, 1, c_white, make_color_rgb(70, 30, 90));
cave_deco_add(spr_cave_deco_crystal_small, 852, FLOOR_Y, 1, c_white, make_color_rgb(50, 20, 70));
cave_deco_add(spr_cave_deco_mush_b, 420, FLOOR_Y);
cave_fx_init();
snd_amb = audio_play_sound(snd_cave_ambience, 0, true, 0);
audio_sound_gain(snd_amb, 0.5, 1500);
depth = 290;
