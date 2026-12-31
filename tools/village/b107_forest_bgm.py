# b107: музыка лесов в obj_bgm (после b106).
# - snd_music_magic_forest (Alla_Max_Magic_Forest_demo.mp3): предлесье (rm_forest_entrance), магический лес
#   (rm_mystic_forest); в доме лесника и хижине Мазагора — та же, тише;
# - snd_music_scary_forest (Alla_Max_Scary_Forest_demo.mp3): боевой лес (rm_magic_path).
# Ямы, пещеры и испытания — по-прежнему тишина. Звуки леса (obj_ambience) звучат под музыкой.
# python3 b107_forest_bgm.py <project> <magic.mp3> <scary.mp3>
import sys, os, shutil, subprocess

P, MAGIC, SCARY = sys.argv[1:4]

def sound(name, src):
    d = f'{P}/sounds/{name}'; os.makedirs(d, exist_ok=True)
    shutil.copyfile(src, f'{d}/{name}.mp3')
    dur = [l for l in subprocess.run(['afinfo', src], capture_output=True, text=True).stdout.splitlines() if 'estimated duration' in l][0].split()[2]
    y = open(f'{P}/sounds/snd_music_island/snd_music_island.yy').read().replace('snd_music_island', name).replace('"duration":111.699592', f'"duration":{dur}')
    open(f'{d}/{name}.yy', 'w').write(y)
    yp = f'{P}/max_farm_demo.yyp'; s = open(yp).read()
    a = '    {"id":{"name":"snd_music_island","path":"sounds/snd_music_island/snd_music_island.yy",},},\n'
    b = a.replace('snd_music_island', name)
    if b not in s: open(yp, 'w').write(s.replace(a, a + b))
sound('snd_music_magic_forest', MAGIC)
sound('snd_music_scary_forest', SCARY)

fp = f'{P}/objects/obj_bgm/Step_0.gml'; t = open(fp).read()
OLD = '    case rm_justin_house:    _snd = snd_music_village; _out = false; break;\n}\n'
NEW = ('    case rm_justin_house:    _snd = snd_music_village; _out = false; break;\n'
       '    // b107: леса\n'
       '    case rm_forest_entrance:\n'
       '    case rm_mystic_forest:   _snd = snd_music_magic_forest; break;\n'
       '    case rm_forester_house:\n'
       '    case rm_mazagor_hut:     _snd = snd_music_magic_forest; _out = false; break;\n'
       '    case rm_magic_path:      _snd = snd_music_scary_forest; break;\n'
       '}\n')
if NEW not in t:
    assert t.count(OLD) == 1; t = t.replace(OLD, NEW)
    t = t.replace('// Зона комнаты: [песня, на улице?]. Комнаты без зоны (лес, пещеры, испытания) — тишина, там свои звуки.',
                  '// Зона комнаты: [песня, на улице?]. Комнаты без зоны (ямы, пещеры, испытания) — тишина, там свои звуки.')
    open(fp, 'w').write(t)
print('b107 ok')
