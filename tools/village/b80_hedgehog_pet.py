# b80: ТЗ «рюкзак, ёжик и грибница» (12-29). Рюкзак от лесника, ежонок Мазагора в рюкзаке -> домой на ферму,
# живой питомец во дворе, грибница (светящийся гриб). Код GML — в SRC (рядом со скриптом при сборке).
# python3 b80_hedgehog_pet.py <project> <src_dir>
import sys, os, re, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_res

P, SRC = sys.argv[1], sys.argv[2]
rd = lambda f: open(os.path.join(SRC, f)).read()


def rep(path, old, new, n=1):
    p = f'{P}/{path}'; s = open(p).read()
    assert s.count(old) == n, (path, old[:60], s.count(old))
    open(p, 'w').write(s.replace(old, new))


# ---------- скрипт ----------
d = f'{P}/scripts/scr_hedgehog_pet'
if not os.path.exists(d):
    os.makedirs(d)
    open(f'{d}/scr_hedgehog_pet.yy', 'w').write(open(f'{P}/scripts/scr_stable/scr_stable.yy').read().replace('scr_stable', 'scr_hedgehog_pet'))
open(f'{d}/scr_hedgehog_pet.gml', 'w').write(rd('scr_hedgehog_pet.gml'))

# ---------- объекты ----------
for name, ev in [
    ('obj_hh_scene', {(0, 0, 'Create_0.gml'): rd('hh_scene_Create_0.gml'), (3, 0, 'Step_0.gml'): rd('hh_scene_Step_0.gml'),
                      (8, 0, 'Draw_0.gml'): rd('hh_scene_Draw_0.gml'), (12, 0, 'CleanUp_0.gml'): rd('hh_scene_CleanUp_0.gml')}),
    ('obj_mycelium', {(0, 0, 'Create_0.gml'): rd('myc_Create_0.gml'), (3, 0, 'Step_0.gml'): rd('myc_Step_0.gml'),
                      (8, 0, 'Draw_0.gml'): rd('myc_Draw_0.gml')}),
]:
    if os.path.exists(f'{P}/objects/{name}'):
        shutil.rmtree(f'{P}/objects/{name}')
    gm_res.obj(P, name, None, None, ev, solid=False)
gm_res.add_to_yyp(P, ['obj_hh_scene', 'obj_mycelium'])
yp = f'{P}/max_farm_demo.yyp'; s = open(yp).read()
if '"scr_hedgehog_pet"' not in s:
    i = s.index('  "resources":['); j = s.index('\n  ],', i)
    s = s[:j] + '\n    {"id":{"name":"scr_hedgehog_pet","path":"scripts/scr_hedgehog_pet/scr_hedgehog_pet.yy",},},' + s[j:]
    open(yp, 'w').write(s)

for ev in ('Create_0', 'Step_0', 'Draw_0'):
    open(f'{P}/objects/obj_mz_friend/{ev}.gml', 'w').write(rd(f'friend_{ev}.gml'))

# ---------- Мазагор: состояния ежонка, события, вход в комнату ----------
rep('scripts/scr_mazagor/scr_mazagor.gml',
    '    if (!variable_global_exists("forest_friends")) global.forest_friends = [];   // ID приручённых существ\n',
    '    if (!variable_global_exists("forest_friends")) global.forest_friends = [];   // ID приручённых существ\n'
    '    if (!variable_struct_exists(global.mz, "agreed")) global.mz.agreed = false;  // ежонок уже звал Макс в друзья (b80)\n'
    '    if (global.mz.friend == "tamed") global.mz.friend = "homed";                 // до b80: сразу жил на ферме — так и оставляем\n')
rep('scripts/scr_mazagor/scr_mazagor.gml',
    '''        case "mz_friend_ask":
            mz_choice("Макс:", "", ["Есть. Хочешь жить у меня?", "Давай ещё погуляем в лесу."], ["mz_friend_yes", ""]);
            return true;
        case "mz_friend_yes":
            dialog_seq_start([forest_page("hedgehog", ["Только я во сне соплю. Совсем немножко."]),
                              mz_note("", ["У Макс появился лесной друг!"])], "mz_friend_done");
            return true;
        case "mz_friend_done":
            global.mz.friend = "tamed";
            if (!array_contains(global.forest_friends, MZ_FRIEND_ID)) array_push(global.forest_friends, MZ_FRIEND_ID);
            with (obj_mz_friend) leave_t = 0;                          // убегает — дальше живёт у дома Макс
            audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.4);
            return true;
    }
    return false;''',
    '''    }
    return hh_on_event(_event);                                       // выбор ежонка, рюкзак, перенос, грибница (scr_hedgehog_pet, b80)''')
rep('scripts/scr_mazagor/scr_mazagor.gml',
    '    if (room == rm_farm        && _f == "tamed")   instance_create_depth(MZ_FRIEND_FARM_X, MZ_FRIEND_FARM_Y, -MZ_FRIEND_FARM_Y, obj_mz_friend);',
    '    if (room == rm_farm        && _f == "homed")   instance_create_depth(MZ_FRIEND_FARM_X, MZ_FRIEND_FARM_Y, -MZ_FRIEND_FARM_Y, obj_mz_friend);\n'
    '    // "carried" — экземпляра нет нигде: мордочка в рюкзаке на Макс')
rep('scripts/scr_mazagor/scr_mazagor.gml',
    '    var _f = global.mz.friend;\n    if (room == rm_magic_path && _f == "peek")',
    '    var _f = global.mz.friend;\n    hh_room_start();                                                   // ферма: домашняя сцена, грибница (b80)\n    if (room == rm_magic_path && _f == "peek")')

# ---------- лесник: рюкзак ----------
rep('scripts/scr_forest_episode/scr_forest_episode.gml',
    '        forest_page("max", ["Спасибо вам большое!", "Я буду осторожна."]),\n        forester_page(["Ступай. И возвращайся целой."], 4, 3)',
    '        forest_page("max", ["Спасибо вам большое!", "Я буду осторожна."])\n    ], forester_backpack_pages(), [   // b80: походный рюкзачок\n        forester_page(["Ступай. И возвращайся целой."], 4, 3)')
rep('scripts/scr_forest_episode/scr_forest_episode.gml',
    'function forester_pages() {\n    return [\n',
    'function forester_pages() {\n    return array_concat([\n')
rep('scripts/scr_forest_episode/scr_forest_episode.gml',
    '        forester_page(["Ступай. И возвращайся целой."], 4, 3)\n    ];\n}',
    '        forester_page(["Ступай. И возвращайся целой."], 4, 3)\n    ]);\n}')
rep('scripts/scr_forest_episode/scr_forest_episode.gml',
    '            inventory_add("plantain_balm", 1);\n            audio_play_sound(snd_ui_click, 0, false, 0.8, 0, 1.6);\n            break;',
    '            inventory_add("plantain_balm", 1);\n            hhp_give_backpack();             // и походный рюкзачок (scr_hedgehog_pet, b80)\n            break;')
rep('objects/obj_forester/Step_0.gml',
    'if (near_player && keyboard_check_pressed(ord("E"))) {\n',
    'if (near_player && keyboard_check_pressed(ord("E")) && !backpack_owned()) {   // знакомство было до рюкзака (b80): только рюкзак\n'
    '    dialog_seq_start(array_concat([forester_page(["А, Макс! Хорошо, что заглянула."], 5, 3)], forester_backpack_pages()), "forester_backpack");\n'
    '    exit;\n}\n'
    'if (near_player && keyboard_check_pressed(ord("E"))) {\n')

# ---------- день: рост грибницы ----------
rep('objects/obj_day_controller/Step_0.gml',
    '        tree_update_sprite();\n    }\n}',
    '        tree_update_sprite();\n    }\n\n    // Грибница ежонка: утро — гриб готов (scr_hedgehog_pet, b80)\n    hhp_new_day();\n}')

# ---------- Макс: рюкзак на спине, статус в HUD ----------
rep('objects/obj_max/Create_0.gml', 'joy_t    = 0;\n', 'joy_t    = 0;\nis_running = false;   // бежит (Shift) — для рюкзака с ежонком (b80)\n')
rep('objects/obj_max/Step_0.gml',
    'var _run = (move_x != 0 || move_y != 0) && keyboard_check(vk_shift) && run_unlocked();\n',
    'var _run = (move_x != 0 || move_y != 0) && keyboard_check(vk_shift) && run_unlocked();\nis_running = _run;\n')
rep('objects/obj_max/Draw_0.gml',
    'else if (variable_instance_exists(id, "max_flip") && max_flip < 0)\n    draw_sprite_ext(sprite_index, image_index, _dx + 32, _dy, -1, 1, 0, c_white, image_alpha);   // зеркально (origin 16 в кадре 64)\nelse draw_sprite_ext(sprite_index, image_index, _dx, _dy, image_xscale, image_yscale, image_angle, image_blend, image_alpha);',
    'else {\n    hh_draw_backpack(_dx, _dy, false);   // рюкзак лесника за спиной (сбоку) — scr_hedgehog_pet, b80\n'
    '    if (variable_instance_exists(id, "max_flip") && max_flip < 0)\n        draw_sprite_ext(sprite_index, image_index, _dx + 32, _dy, -1, 1, 0, c_white, image_alpha);   // зеркально (origin 16 в кадре 64)\n'
    '    else draw_sprite_ext(sprite_index, image_index, _dx, _dy, image_xscale, image_yscale, image_angle, image_blend, image_alpha);\n'
    '    hh_draw_backpack(_dx, _dy, true);    // рюкзак со спины / лямки спереди, мордочка ежонка\n}')
rep('objects/obj_max/Draw_64.gml',
    'if (variable_global_exists("side_view") && global.side_view) exit;   // в пещере хотбара нет — руки заняты прыжками\n',
    'if (variable_global_exists("side_view") && global.side_view) exit;   // в пещере хотбара нет — руки заняты прыжками\nhh_draw_status();   // «Ежонок в рюкзаке» (scr_hedgehog_pet, b80)\n')

# ---------- журнал ----------
rep('scripts/scr_diary_quests/scr_diary_quests.gml',
    '    mz_quests(_list);                        // дары Мазагора: "Голос леса" (scr_mazagor, b71)\n',
    '    mz_quests(_list);                        // дары Мазагора: "Голос леса" (scr_mazagor, b71)\n    hh_quests(_list);                        // ежонок в рюкзаке — отнести домой (scr_hedgehog_pet, b80)\n')
print('b80 ok')
