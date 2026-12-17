# Партия 61: лягушонок с прыг-печеньем в начале тропы в лес магии (rm_magic_path, 250,420 — до Пуфа), 12-17.
# Запуск (GameMaker закрыт): python3 tools/village/b61_frog_cookie.py
import os, re
P = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'max_farm_demo'); R = 'rm_magic_path'
p = f'{P}/rooms/{R}/{R}.yy'; s = open(p).read()
if 'obj_frog_cookie' in s: print('уже есть'); raise SystemExit
LINE_RE = r'(?m)^[ \t]*\{"\$GMRInstance":"v4","%Name":"(inst_\w+)"[^\n]*$'
tpl = next(m.group(0) for m in re.finditer(LINE_RE, s) if '"name":"obj_puf"' in m.group(0))
n = 'inst_MPE_FROG'
l = re.sub(r'"%Name":"inst_\w+"', f'"%Name":"{n}"', tpl); l = re.sub(r'"name":"inst_\w+"', f'"name":"{n}"', l)
l = l.replace('"objectId":{"name":"obj_puf","path":"objects/obj_puf/obj_puf.yy",}', '"objectId":{"name":"obj_frog_cookie","path":"objects/obj_frog_cookie/obj_frog_cookie.yy",}')
l = re.sub(r'"x":[-\d.]+,"y":[-\d.]+', '"x":250.0,"y":420.0', l)
i = s.index('"%Name":"Instances","depth"'); a = s.index('"instances":[', i) + len('"instances":[')
s = s[:a] + '\n' + l + s[a:]
a = s.index('"instanceCreationOrder":[') + len('"instanceCreationOrder":[')
s = s[:a] + f'\n    {{"name":"{n}","path":"rooms/{R}/{R}.yy",}},' + s[a:]
open(p, 'w').write(s); print('лягушонок добавлен')
