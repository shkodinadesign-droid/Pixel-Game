# Партия 59: враги на тропе в лес магии (rm_magic_path) — два Пуфика и Шиш ниже по тропе (scr_battle, 12-17).
# Запуск (GameMaker закрыт): python3 tools/village/b59_magic_path_enemies.py
import os, re
P = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'max_farm_demo'); R = 'rm_magic_path'
p = f'{P}/rooms/{R}/{R}.yy'; s = open(p).read()
if 'obj_enemy_pufik' in s: print('уже есть'); raise SystemExit
LINE_RE = r'(?m)^[ \t]*\{"\$GMRInstance":"v4","%Name":"(inst_\w+)"[^\n]*$'
tpl = next(m.group(0) for m in re.finditer(LINE_RE, s) if '"name":"obj_tree_pine"' in m.group(0))
new = []
for i, (obj, x, y) in enumerate([('obj_enemy_pufik', 672, 560), ('obj_enemy_pufik', 608, 880), ('obj_enemy_shish', 640, 1250)]):
    n = f'inst_MPE_{i:02d}'
    l = re.sub(r'"%Name":"inst_\w+"', f'"%Name":"{n}"', tpl); l = re.sub(r'"name":"inst_\w+"', f'"name":"{n}"', l)
    l = l.replace('"objectId":{"name":"obj_tree_pine","path":"objects/obj_tree_pine/obj_tree_pine.yy",}', f'"objectId":{{"name":"{obj}","path":"objects/{obj}/{obj}.yy",}}')
    l = re.sub(r'"x":[-\d.]+,"y":[-\d.]+', f'"x":{float(x)},"y":{float(y)}', l)
    new.append((n, l))
i = s.index('"%Name":"Instances","depth"'); a = s.index('"instances":[', i) + len('"instances":[')
s = s[:a] + ''.join('\n' + l for _, l in new) + s[a:]
a = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
s = s[:a] + ''.join(f'\n    {{"name":"{n}","path":"rooms/{R}/{R}.yy",}},' for n, _ in new) + s[a:]
open(p, 'w').write(s); print('враги добавлены')
