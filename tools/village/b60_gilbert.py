# Партия 60: Гилберт на тропе в лес магии (rm_magic_path, 608,1010 — между вторым пуфиком и Шишем), 12-17.
# Запуск (GameMaker закрыт): python3 tools/village/b60_gilbert.py
import os, re
P = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'max_farm_demo'); R = 'rm_magic_path'
p = f'{P}/rooms/{R}/{R}.yy'; s = open(p).read()
if 'obj_gilbert' in s: print('уже есть'); raise SystemExit
LINE_RE = r'(?m)^[ \t]*\{"\$GMRInstance":"v4","%Name":"(inst_\w+)"[^\n]*$'
tpl = next(m.group(0) for m in re.finditer(LINE_RE, s) if '"name":"obj_enemy_shish"' in m.group(0))
n = 'inst_MPE_GIL'
l = re.sub(r'"%Name":"inst_\w+"', f'"%Name":"{n}"', tpl); l = re.sub(r'"name":"inst_\w+"', f'"name":"{n}"', l)
l = l.replace('"objectId":{"name":"obj_enemy_shish","path":"objects/obj_enemy_shish/obj_enemy_shish.yy",}', '"objectId":{"name":"obj_gilbert","path":"objects/obj_gilbert/obj_gilbert.yy",}')
l = re.sub(r'"x":[-\d.]+,"y":[-\d.]+', '"x":608.0,"y":1010.0', l)
i = s.index('"%Name":"Instances","depth"'); a = s.index('"instances":[', i) + len('"instances":[')
s = s[:a] + '\n' + l + s[a:]
a = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
s = s[:a] + f'\n    {{"name":"{n}","path":"rooms/{R}/{R}.yy",}},' + s[a:]
open(p, 'w').write(s); print('Гилберт добавлен')
