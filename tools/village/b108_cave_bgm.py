# b108: музыка пещер в obj_bgm (после b107) — snd_music_cave (Alla_Max_Cave_demo.mp3, «Путь по пещере»).
# Одна песня на всю цепочку: пещера, арена Глиняного стража, ледяное испытание, коридор, испытание доброты,
# зал меча и ямы предлесья — между залами играет без перерыва. Звуки пещер (snd_cave_ambience) — под музыкой.
# python3 b108_cave_bgm.py <project> <cave.mp3>
import sys, os, shutil, subprocess

P, CAVE = sys.argv[1:3]
name = 'snd_music_cave'
d = f'{P}/sounds/{name}'; os.makedirs(d, exist_ok=True)
shutil.copyfile(CAVE, f'{d}/{name}.mp3')
dur = [l for l in subprocess.run(['afinfo', CAVE], capture_output=True, text=True).stdout.splitlines() if 'estimated duration' in l][0].split()[2]
y = open(f'{P}/sounds/snd_music_island/snd_music_island.yy').read().replace('snd_music_island', name).replace('"duration":111.699592', f'"duration":{dur}')
open(f'{d}/{name}.yy', 'w').write(y)
yp = f'{P}/max_farm_demo.yyp'; s = open(yp).read()
a = '    {"id":{"name":"snd_music_island","path":"sounds/snd_music_island/snd_music_island.yy",},},\n'
b = a.replace('snd_music_island', name)
if b not in s: open(yp, 'w').write(s.replace(a, a + b))

fp = f'{P}/objects/obj_bgm/Step_0.gml'; t = open(fp).read()
OLD = '    case rm_magic_path:      _snd = snd_music_scary_forest; break;\n}\n'
NEW = ('    case rm_magic_path:      _snd = snd_music_scary_forest; break;\n'
       '    // b108: пещеры и испытания — одна песня на всю цепочку\n'
       '    case rm_cave:\n'
       '    case rm_cave_arena:\n'
       '    case rm_trial_2_ice:\n'
       '    case rm_trial3_corridor:\n'
       '    case rm_trial3_tish:\n'
       '    case rm_trial3_sword:\n'
       '    case rm_forest_pit:      _snd = snd_music_cave; break;\n'
       '}\n')
if NEW not in t:
    assert t.count(OLD) == 1; t = t.replace(OLD, NEW)
    t = t.replace('Комнаты без зоны (ямы, пещеры, испытания) — тишина, там свои звуки.', 'Комнаты без зоны — тишина.')
    open(fp, 'w').write(t)
print('b108 ok')
