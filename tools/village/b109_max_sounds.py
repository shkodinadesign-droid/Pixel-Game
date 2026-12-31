# b109: звуки Макс, набор 2 (Max_Sounds_02.zip) — шаги, речь, чувства, прыжок/приземление/удар, вещи.
# - 50 звуков из пакета (имя = имя файла); snd_book_open — новый файл вместо старого (дневник уже им пользуется);
# - scr_max_sounds: max_step / talk_tick из пакета + step_surface, talk_voice, max_emo_sound, room_is_indoor, sfx_door;
# - шаги Макс: поверхность по комнате (ферма — трава, на грядке — земля; деревня — земля; нижний город — камень;
#   дома и лавки — дерево; лес — трава); в пещерах (obj_max_side) — камень по кадрам ходьбы, прыжок, приземление, удар;
# - диалоги (dialog_draw_simple): «тик» дерева на каждую вторую букву, пока персонаж «говорит», у каждого своя высота;
#   у Макс в начале реплики — звук чувства по смыслу (удивление, раздумье, смешок, ура, идея, грусть, ворчание, вопрос);
# - двери: вход в дом — открывается, выход — закрывается (scr_doors, хижина Мазагора, ковёр-выход);
# - монеты — при любом изменении суммы (obj_ui_coins_hud); сундуки; подбор фруктов, моркови, камней, добычи;
#   страница — листание дневника и зелёной тетради. snd_chop пока без места (в игре нет топора).
# python3 b109_max_sounds.py <project> <Max_Sounds_02 dir>
import sys, os, re, glob, shutil, subprocess

P, A = sys.argv[1:3]
yp = f'{P}/max_farm_demo.yyp'
TPL = open(f'{P}/sounds/snd_ui_click/snd_ui_click.yy').read()
wavs = sorted(glob.glob(f'{A}/*/*.wav'))
assert len(wavs) == 50, len(wavs)
for w in wavs:
    name = os.path.basename(w)[:-4]
    d = f'{P}/sounds/{name}'
    if os.path.isdir(d):
        for f in os.listdir(d):
            if not f.endswith('.yy'): os.remove(f'{d}/{f}')
    os.makedirs(d, exist_ok=True)
    shutil.copyfile(w, f'{d}/{name}.wav')
    dur = [l for l in subprocess.run(['afinfo', w], capture_output=True, text=True).stdout.splitlines() if 'estimated duration' in l][0].split()[2]
    y = TPL.replace('snd_ui_click', name)
    y = re.sub(r'"duration":[\d.]+', f'"duration":{dur}', y)
    y = re.sub(r'"soundFile":"[^"]*"', f'"soundFile":"{name}.wav"', y)
    y = re.sub(r'"channelFormat":\d+', '"channelFormat":0', y)
    open(f'{d}/{name}.yy', 'w').write(y)
    s = open(yp).read()
    if f'"name":"{name}","path":"sounds/' not in s:
        i = s.index('  "resources":['); j = s.index('\n  ],', i)
        s = s[:j] + f'\n    {{"id":{{"name":"{name}","path":"sounds/{name}/{name}.yy",}},}},' + s[j:]; open(yp, 'w').write(s)

# --- скрипт ---
src = open(f'{A}/scr_max_sounds.gml').read()
src = src.replace('// Звуки Макс, версия 2. Для GameMaker 2022.8 и новее.\n// Импортируй все .wav, имя звука = имя файла без .wav. Старый набор 1 удали.\n',
                  '// Звуки Макс, версия 2 (Max_Sounds_02, b109). max_step и talk_tick — из пакета, ниже — подключение к игре.\n')
assert 'function max_step' in src and 'function talk_tick' in src
src += '''

// ======================================================================
// b109: подключение к игре
// ======================================================================

/// Помещения (дома, лавки, амбар, хижины) — шаги по дереву, двери открываются / закрываются
function room_is_indoor(_r) {
    switch (_r) {
        case rm_house_inside: case room_barn: case rm_bakery: case rm_joshua_shop: case rm_butcher_shop:
        case rm_bamban_shop: case rm_clinic_reception: case rm_inventor_workshop: case rm_maggie_house:
        case rm_justin_house: case rm_forester_house: case rm_mazagor_hut:
            return true;
    }
    return false;
}

/// Поверхность под ногами Макс (вид сверху): "grass", "dirt", "wood", "stone"
function step_surface() {
    if (room_is_indoor(room)) return "wood";
    switch (room) {
        case rm_village:     return "dirt";
        case rm_lower_town:
        case rm_secret_room: return "stone";
    }
    if (room == rm_farm && instance_exists(obj_max)) {     // на грядке — земля
        var _m = instance_find(obj_max, 0);
        if (instance_position((_m.bbox_left + _m.bbox_right) * 0.5, _m.bbox_bottom, obj_soil) != noone) return "dirt";
    }
    return "grass";
}

/// Высота «тика» по имени говорящего: Макс — 1, у остальных свой голос
function talk_voice(_speaker) {
    if (string_pos("Макс", _speaker) == 1)    return 1;
    if (string_pos("Мэгги", _speaker) > 0)    return 0.82;
    if (string_pos("Джастин", _speaker) == 1) return 0.9;
    if (string_pos("Тоби", _speaker) == 1)    return 1.18;
    var _h = 0;
    for (var i = 1; i <= string_length(_speaker); i++) _h = (_h * 31 + ord(string_char_at(_speaker, i))) mod 9973;
    return 0.86 + (_h mod 33) / 100;          // 0.86..1.18
}

/// Звук чувства Макс для реплики (или -1). Играть один раз в начале реплики.
function max_emo_sound(_t) {
    var _l = string_lower(_t);
    if (string_pos("Ура", _t) == 1 || string_pos("ура", _l) == 1)                       return snd_emo_laugh;
    if (string_pos("ничего себе", _l) > 0 || string_pos("Ого", _t) == 1 || string_pos("Ух ты", _t) == 1) return snd_emo_wow;
    if (string_pos("идея", _l) > 0 || string_pos("придумала", _l) > 0)                    return snd_emo_idea;
    if (string_pos("люблю", _l) > 0 || string_pos("♥", _t) > 0)                          return snd_emo_love;
    if (string_pos("Эх", _t) == 1 || string_pos("жаль", _l) > 0 || string_pos("грустно", _l) > 0) return choose(snd_emo_sad_1, snd_emo_sad_2);
    if (string_pos("Ну вот", _t) == 1 || string_pos("Ну уж нет", _t) == 1 || string_pos("Фу,", _t) == 1) return snd_emo_grumpy;
    switch (max_expression(_t)) {
        case 3: return choose(snd_emo_surprise_1, snd_emo_surprise_2);
        case 2: return snd_emo_think;
        case 4: return choose(snd_emo_chuckle_1, snd_emo_chuckle_2);
    }
    if (string_length(_t) <= 30 && string_char_at(_t, string_length(_t)) == "?")        return snd_emo_ask;
    return -1;
}

/// Дверь: в дом — открывается, из дома — закрывается
function sfx_door(_from, _to) {
    var _a = room_is_indoor(_from), _b = room_is_indoor(_to);
    if (_b && !_a)      audio_play_sound(snd_door_open, 2, false, 0.7);
    else if (_a && !_b) audio_play_sound(snd_door_close, 2, false, 0.7);
}
'''
sd = f'{P}/scripts/scr_max_sounds'; os.makedirs(sd, exist_ok=True)
open(f'{sd}/scr_max_sounds.gml', 'w').write(src)
open(f'{sd}/scr_max_sounds.yy', 'w').write(open(f'{P}/scripts/scr_doors/scr_doors.yy').read().replace('scr_doors', 'scr_max_sounds'))
s = open(yp).read()
if '"name":"scr_max_sounds"' not in s:
    i = s.index('  "resources":['); j = s.index('\n  ],', i)
    s = s[:j] + '\n    {"id":{"name":"scr_max_sounds","path":"scripts/scr_max_sounds/scr_max_sounds.yy",},},' + s[j:]; open(yp, 'w').write(s)

# --- вызовы ---
def code(path, old, new, count=1):
    fp = f'{P}/{path}'; t = open(fp).read()
    if new in t: return
    assert t.count(old) == count, (path, old[:70], t.count(old)); open(fp, 'w').write(t.replace(old, new))

code('objects/obj_max/Step_0.gml',
     '        audio_play_sound(footstep_sounds[irandom(array_length(footstep_sounds) - 1)], 1, false, 0.5);\n',
     '        max_step(step_surface());   // b109: трава / земля / дерево / камень\n')

code('objects/obj_max_side/Step_0.gml',
     '    vsp = JUMP_V; jbuf = 0; coyote = 0; on_ground = false; jumps += 1;\n',
     '    vsp = JUMP_V; jbuf = 0; coyote = 0; on_ground = false; jumps += 1;\n    audio_play_sound(snd_max_jump, 1, false, 0.8);   // b109\n')
code('objects/obj_max_side/Step_0.gml',
     'if (hurt_t > 0) hurt_t -= 1;\n',
     'if (hurt_t > 0) hurt_t -= 1;\n\n'
     '// b109: шаги по камню (каждые два кадра ходьбы), приземление после полёта, вскрик при попадании\n'
     'if (!variable_instance_exists(id, "sfx_air")) { sfx_air = 0; sfx_step = 0; sfx_hurt = hurt_t; }\n'
     'if (!on_ground) sfx_air += 1;\n'
     'else { if (sfx_air > 6) audio_play_sound(snd_max_land, 1, false, 0.8); sfx_air = 0; }\n'
     'if (on_ground && hsp != 0) { var _st = floor(anim_t / 2); if (_st != sfx_step) { sfx_step = _st; max_step("stone"); } }\n'
     'else sfx_step = 0;\n'
     'if (hurt_t > sfx_hurt) audio_play_sound(snd_max_hurt, 2, false);\n'
     'sfx_hurt = hurt_t;\n')

D = 'scripts/scr_dialog_draw_bg/scr_dialog_draw_bg.gml'
code(D, '        dlg_talk_ms  = clamp(string_length(_all) * 45, 1000, 4000);\n    }\n',
        '        dlg_talk_ms  = clamp(string_length(_all) * 45, 1000, 4000);\n        dlg_tick_n = 0; dlg_emo_done = false;   // b109: звуки речи заново\n    }\n')
code(D, '        global.max_talk_gesture = [0, 2, 0, 3, 1][_expr];       // спокойно / руки в стороны / спокойно / чёлка / показывает\n    }\n',
        '        global.max_talk_gesture = [0, 2, 0, 3, 1][_expr];       // спокойно / руки в стороны / спокойно / чёлка / показывает\n    }\n'
        '    // b109: чувство Макс — один раз в начале реплики; «тик» дерева на каждую вторую букву, пока персонаж говорит\n'
        '    if (!dlg_emo_done) {\n'
        '        dlg_emo_done = true;\n'
        '        if (_portrait == spr_max_portrait) { var _emo = max_emo_sound(_all); if (_emo != -1) audio_play_sound(_emo, 8, false, 0.8); }\n'
        '    }\n'
        '    var _ticks = min(floor((current_time - dlg_talk_t0) / 90), floor(string_length(_all) / 2));\n'
        '    if (dlg_tick_n < _ticks && current_time - dlg_talk_t0 < dlg_talk_ms) {\n'
        '        dlg_tick_n = _ticks;\n'
        '        talk_tick(snd_talk_wood, ["normal", "happy", "normal", "surprised", "happy"][max(0, _expr)], talk_voice(_speaker));\n'
        '    }\n')

code('scripts/scr_doors/scr_doors.gml', '    global.control_locked = true;                        // снимет obj_spawn_controller в новой комнате\n    room_goto(door_room);\n',
     '    global.control_locked = true;                        // снимет obj_spawn_controller в новой комнате\n    sfx_door(room, door_room);                           // b109: дверь дома\n    room_goto(door_room);\n')
code('objects/obj_mzh_door/Step_0.gml', 'audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 0.6);\n', 'sfx_door(room, rm_mazagor_hut);   // b109\n')
code('objects/obj_mzh_exit/Step_0.gml', 'audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 0.6);\n', 'sfx_door(room, rm_magic_path);    // b109\n')
code('objects/obj_carpet_exit/Step_0.gml', 'room_goto(rm_farm);', 'sfx_door(room, rm_farm); room_goto(rm_farm);', 3)

fp = f'{P}/objects/obj_ui_coins_hud/Step_0.gml'; t = open(fp).read()
if 'snd_coins' not in t:
    open(fp, 'w').write(t.rstrip('\n') + '\n\n// b109: звон монет при любом изменении суммы (покупка, продажа, награда)\n'
        'if (variable_global_exists("coins")) {\n'
        '    if (!variable_instance_exists(id, "sfx_coins")) sfx_coins = global.coins;\n'
        '    if (global.coins != sfx_coins) { audio_play_sound(snd_coins, 2, false, 0.6); sfx_coins = global.coins; }\n'
        '}\n')

code('objects/obj_treasure_chest/Step_0.gml', 'opened = true; open_t = 0;', 'opened = true; open_t = 0; audio_play_sound(snd_chest, 2, false, 0.8);   // b109')
code('objects/obj_treasure_chest/Step_0.gml', '        audio_play_sound(snd_rock_land, 0, false, 0.25, 0, 1.8);   // глухой стук крышки\n', '')
code('objects/obj_chest/Step_0.gml', '        instance_create_depth(0, 0, 0, obj_ui_chest);\n',
     '        audio_play_sound(snd_chest, 2, false, 0.8);   // b109\n        instance_create_depth(0, 0, 0, obj_ui_chest);\n')

PK = '    audio_play_sound(snd_item_pickup, 1, false, 0.7);   // b109\n'
code('objects/obj_fruit_tree/Step_0.gml', '    inventory_add(fruit_item, fruit_count);\n', '    inventory_add(fruit_item, fruit_count);\n' + PK)
code('objects/obj_carrot_ready/Step_0.gml', '    inventory_add(ITEM_CARROT, 1);\n', '    inventory_add(ITEM_CARROT, 1);\n' + PK)
code('objects/obj_pear_tree/Step_0.gml', '        inventory_add(ITEM_PEAR, 1);\n', '        inventory_add(ITEM_PEAR, 1);\n    ' + PK)
code('objects/obj_apple_tree_fruit/Step_0.gml', '        inventory_add(fruit_item, 1);\n', '        inventory_add(fruit_item, 1);\n    ' + PK)
code('objects/obj_enemy/Step_0.gml', '                inventory_add(def.drop, 1);\n', '                inventory_add(def.drop, 1);\n            ' + PK)
code('objects/obj_pit_controller/Step_0.gml', '        audio_play_sound(snd_harvest, 0, false, 0.6, 0, 1.2);\n', '        audio_play_sound(snd_item_pickup, 0, false, 0.8);   // b109\n')

PG = 'audio_play_sound(snd_page, 1, false, 0.6)'
code('objects/obj_diary/Step_0.gml', '// ===== DIARY STEP =====\n',
     '// ===== DIARY STEP =====\n\n// b109: шелест страницы — сменилась вкладка или страница заданий\n'
     'if (!variable_instance_exists(id, "sfx_pg")) sfx_pg = [current_tab, quest_page];\n'
     'else if (sfx_pg[0] != current_tab || sfx_pg[1] != quest_page) { ' + PG + '; sfx_pg = [current_tab, quest_page]; }\n')
code('objects/obj_ui_green_notebook/Step_0.gml', 'if (_next) spread += 1;\nelse if (_back) spread -= 1;',
     'if (_next) { spread += 1; ' + PG + '; }   // b109\nelse if (_back) { spread -= 1; ' + PG + '; }')
print('b109 ok')
