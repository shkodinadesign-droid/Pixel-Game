# b106: фоновая музыка по зонам — как в Stardew Valley.
# - snd_music_farm (Alla_Max_Cozy_Farm_demo.mp3) — ферма: rm_farm, дом, амбар;
#   snd_music_village (Alla_Max_Village_demo.mp3) — город: деревня, нижний город, лавки и дома жителей;
# - obj_bgm (постоянный, создаёт obj_day_controller рядом с obj_ambience):
#   * у каждой комнаты своя зона; переход в комнату той же зоны — песня продолжается без перерыва,
#     в помещении тише (как за стеной); в другую зону — старая затихает, короткая тишина, новая плавно входит;
#   * песня играет до конца, потом пауза 20–40 с (слышны только звуки мира) и снова;
#   * в дождь и с 18:00 новая песня не начинается, играющая доигрывает; в лесу, пещерах и испытаниях — тишина
#     (там свои звуки); утром нового дня песня начинается сразу;
#   * пока не затихла песня заставки (obj_music) — ждёт.
# - obj_ambience: с 20:00 на улице фермы и города — сверчки (в Stardew ночью вместо музыки звуки ночи).
# python3 b106_bgm.py <project> <farm.mp3> <village.mp3>
import sys, os, shutil, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_res

P, FARM, VIL = sys.argv[1:4]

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
sound('snd_music_farm', FARM)
sound('snd_music_village', VIL)

CREATE = '''// ===== ФОНОВАЯ МУЗЫКА ПО ЗОНАМ (CREATE) — как в Stardew Valley (b106) =====
// Один постоянный объект, создаётся obj_day_controller (Create) рядом с obj_ambience.
// У каждой комнаты своя зона (bgm_zone в Step). Та же зона — песня продолжается (в помещении тише);
// другая — старая затихает, короткая тишина, новая плавно входит. Песня играет до конца, затем пауза
// и снова. В дождь и вечером новая песня не начинается, играющая доигрывает. Без зоны — тишина.

BGM_VOL      = 0.45;    // громкость на улице
BGM_IN       = 0.6;     // в помещении — доля уличной (как за стеной)
BGM_FADE_OUT = 1500;    // мс: затихание при смене зоны
BGM_FADE_IN  = 2000;    // мс: появление новой песни
BGM_GAP      = 60;      // шагов тишины между старой и новой песней (1 с)
BGM_PAUSE_MIN = 20;     // с: пауза после того, как песня доиграла
BGM_PAUSE_MAX = 40;
BGM_EVENING  = 18;      // с этого часа новая песня не начинается

cur_snd  = -1;          // ресурс, который играет (или затихает)
cur_id   = -1;          // id воспроизведения
cur_vol  = 0;           // целевая громкость сейчас
fading   = false;       // старая песня затихает перед сменой
wait_t   = 0;           // шагов до следующей песни (тишина)
last_day = -1;          // смена дня — утром песня начинается сразу
'''

STEP = '''// ===== ФОНОВАЯ МУЗЫКА ПО ЗОНАМ (STEP) — b106 =====
// Зона комнаты: [песня, на улице?]. Комнаты без зоны (лес, пещеры, испытания) — тишина, там свои звуки.
var _snd = -1, _out = true;
switch (room) {
    case rm_farm:            _snd = snd_music_farm; break;
    case rm_house_inside:
    case room_barn:          _snd = snd_music_farm; _out = false; break;
    case rm_village:
    case rm_lower_town:      _snd = snd_music_village; break;
    case rm_bakery:
    case rm_joshua_shop:
    case rm_butcher_shop:
    case rm_bamban_shop:
    case rm_clinic_reception:
    case rm_inventor_workshop:
    case rm_maggie_house:
    case rm_justin_house:    _snd = snd_music_village; _out = false; break;
}

// Песня заставки ещё затихает — не перебиваем
if (instance_exists(obj_music)) exit;

var _dc   = instance_exists(obj_day_controller);
var _day  = _dc ? obj_day_controller.day_index : 0;
var _hour = _dc ? obj_day_controller.hour : 12;
var _rain = variable_global_exists("rain_day") && (_day == global.rain_day);
var _may_start = !_rain && _hour < BGM_EVENING && !instance_exists(obj_cutscene_frog_night);
if (_day != last_day) { last_day = _day; wait_t = min(wait_t, BGM_GAP); }   // новое утро — без долгой паузы

var _playing = (cur_id >= 0 && audio_is_playing(cur_id));
if (!_playing && cur_id >= 0) {                      // доиграла (или остановлена)
    cur_id = -1;
    if (!fading && cur_snd == _snd) wait_t = room_speed * irandom_range(BGM_PAUSE_MIN, BGM_PAUSE_MAX);
    else wait_t = BGM_GAP;
    if (fading) cur_snd = -1;
    fading = false;
}

// Другая зона (или тишина) — текущая песня затихает
if (_playing && cur_snd != _snd && !fading) {
    fading = true;
    audio_sound_gain(cur_id, 0, BGM_FADE_OUT);
}
if (_playing && fading && audio_sound_get_gain(cur_id) <= 0.01) {
    audio_stop_sound(cur_id);
    cur_id = -1; cur_snd = -1; fading = false;
    wait_t = BGM_GAP;
    _playing = false;   // остановлена — громкость ниже не трогаем
}

// Та же зона: улица / помещение — только громкость
if (_playing && !fading) {
    var _v = BGM_VOL * (_out ? 1 : BGM_IN);
    if (_v != cur_vol) { cur_vol = _v; audio_sound_gain(cur_id, _v, 800); }
}

// Тишина — ждём; потом новая песня (если можно)
if (cur_id < 0) {
    if (_snd != cur_snd) wait_t = min(wait_t, BGM_GAP);   // ушла в другую зону во время паузы
    if (wait_t > 0) wait_t--;
    else if (_snd != -1 && _may_start) {
        cur_snd = _snd;
        cur_vol = BGM_VOL * (_out ? 1 : BGM_IN);
        cur_id  = audio_play_sound(_snd, 1, false, 0);
        audio_sound_gain(cur_id, cur_vol, BGM_FADE_IN);
    }
}
'''

CLEAN = '// ===== ФОНОВАЯ МУЗЫКА (CLEANUP) =====\nif (cur_id >= 0) audio_stop_sound(cur_id);\n'

if not os.path.exists(f'{P}/objects/obj_bgm'):
    gm_res.obj(P, 'obj_bgm', None, None, {(0, 0, 'Create_0.gml'): CREATE, (3, 0, 'Step_0.gml'): STEP, (12, 0, 'CleanUp_0.gml'): CLEAN}, solid=False)
    y = f'{P}/objects/obj_bgm/obj_bgm.yy'; t = open(y).read()
    assert '"persistent":false' in t; open(y, 'w').write(t.replace('"persistent":false', '"persistent":true'))
    gm_res.add_to_yyp(P, ['obj_bgm'])
else:
    for f, c in (('Create_0.gml', CREATE), ('Step_0.gml', STEP), ('CleanUp_0.gml', CLEAN)): open(f'{P}/objects/obj_bgm/{f}', 'w').write(c)

def code(path, old, new):
    fp = f'{P}/{path}'; t = open(fp).read()
    if new in t: return
    assert t.count(old) == 1, (path, old[:60]); open(fp, 'w').write(t.replace(old, new))
A = 'if (!instance_exists(obj_ambience)) instance_create_depth(0, 0, -100, obj_ambience);\n'
code('objects/obj_day_controller/Create_0.gml', A, A + 'if (!instance_exists(obj_bgm)) instance_create_depth(0, 0, -100, obj_bgm);   // b106: музыка по зонам\n')
code('objects/obj_ambience/Step_0.gml',
     '    (_forest && !_night_scene) ? 0.30 : 0,                                      // сверчки\n',
     '    (_forest && !_night_scene) ? 0.30 : ((_outdoor && !_forest && !_rain && !_night_scene && instance_exists(obj_day_controller)\n'
     '        && obj_day_controller.hour >= 20) ? 0.22 : 0),                          // сверчки (b106: и ночью на ферме и в городе)\n')
print('b106 ok')
