# b105: титульный экран (room_title) — живое видео OpenArt вместо статичной картинки.
# - datafiles/video/title_loop.mp4 (1280x720, 20 с, свой звук глушится — играет snd_music_main из obj_music), зациклено;
# - spr_title_logo: надпись MAX FARM из 03_MAX_FARM_Overlay.png (обрезана по краям, позиция на холсте 1920x1080 — в коде);
# - spr_title_video_0: первый кадр ролика — виден, пока видео готовится, и запасной вариант, если видео не открылось;
# - obj_title_controller: кнопки «Играть» и «Выход» в стиле игровых кнопок (scr_dialog_draw_button),
#   мышь / стрелки / Enter / пробел; CleanUp закрывает видео. Затемнение, джингл и переход в rm_farm — прежние.
# python3 b105_title_video.py <project> <video.mp4> <overlay.png> <first_frame.png>
import sys, os, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_anim
from PIL import Image

P, VID, OVL, F0 = sys.argv[1:5]
shutil.copyfile(VID, f'{P}/datafiles/video/title_loop.mp4')
yp = f'{P}/max_farm_demo.yyp'; s = open(yp).read()
INC = '    {"$GMIncludedFile":"","%Name":"title_loop.mp4","CopyToMask":-1,"filePath":"datafiles/video","name":"title_loop.mp4","resourceType":"GMIncludedFile","resourceVersion":"2.0",},\n'
if '"title_loop.mp4"' not in s:
    i = s.index('  "IncludedFiles":[\n') + len('  "IncludedFiles":[\n'); s = s[:i] + INC + s[i:]; open(yp, 'w').write(s)

def frames_of(im): return [[im.getpixel((x, y)) for x in range(im.width)] for y in range(im.height)]
o = Image.open(OVL).convert('RGBA'); assert o.size == (1920, 1080), o.size
b = o.getbbox(); logo = o.crop(b)
print('logo bbox', b)
gm_anim.sprite(P, 'spr_title_logo', [frames_of(logo)], (0, 0), (0, 0, logo.width - 1, logo.height - 1), 0, ('Sprites', 'folders/Sprites.yy'))
f0 = Image.open(F0).convert('RGBA'); assert f0.size == (1280, 720), f0.size
gm_anim.sprite(P, 'spr_title_video_0', [frames_of(f0)], (0, 0), (0, 0, 1279, 719), 0, ('Sprites', 'folders/Sprites.yy'))

O = f'{P}/objects/obj_title_controller'
LX, LY = b[0], b[1]
open(f'{O}/Create_0.gml', 'w').write('''/// CREATE: Title screen controller (MAX FARM)
// b105: фон — зацикленное видео datafiles/video/title_loop.mp4 (звук ролика выключен, музыка — obj_music),
// поверх — надпись spr_title_logo и кнопки «Играть» / «Выход» (как остальные кнопки игры).

enum TitleState { FadeIn, Wait, FadeOut };
state = TitleState.FadeIn;

// Fade
fade_alpha     = 1;
fade_in_speed  = 0.02;
fade_out_speed = 0.03;

// Таймер
t = 0;

// Видео
video_open("video/title_loop.mp4");
video_enable_loop(true);
video_set_volume(0);

// Надпись: место на холсте 1920x1080 (как в 03_MAX_FARM_Overlay.png)
logo_x = ''' + str(LX) + ''';
logo_y = ''' + str(LY) + ''';

// Кнопки
buttons = ["Играть", "Выход"];
sel = 0;          // выбранная кнопка (клавиатура / наведение мыши)
btn_rects = [];   // [x1, y1, x2, y2] в GUI — считает Draw GUI
choice = -1;      // что нажали: 0 — играть, 1 — выход

// Безопасный индекс джингла (если нет — будет -1)
snd_title_idx = asset_get_index("snd_title_jingle");
played_jingle = false;
''')

open(f'{O}/Step_0.gml', 'w').write('''/// STEP: Title logic

t += 1;

switch (state) {

    case TitleState.FadeIn:
        fade_alpha = max(0, fade_alpha - fade_in_speed);

        if (fade_alpha <= 0) {
            fade_alpha = 0;

            if (!played_jingle && snd_title_idx != -1) {
                audio_play_sound(snd_title_idx, 1, false);
                played_jingle = true;
            }

            state = TitleState.Wait;
        }
    break;

    case TitleState.Wait:
        // b105: выбор кнопки — стрелки / W S, наведение мыши; нажатие — Enter, пробел, клик по кнопке
        var _n = array_length(buttons);
        if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W")))   sel = (sel + _n - 1) mod _n;
        if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) sel = (sel + 1) mod _n;

        var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
        var _over = -1;
        for (var i = 0; i < array_length(btn_rects); i++) {
            var _r = btn_rects[i];
            if (point_in_rectangle(_mx, _my, _r[0], _r[1], _r[2], _r[3])) _over = i;
        }
        if (_over != -1 && (window_mouse_get_delta_x() != 0 || window_mouse_get_delta_y() != 0)) sel = _over;

        var _press = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);
        if (mouse_check_button_pressed(mb_left) && _over != -1) { sel = _over; _press = true; }

        if (_press) {
            choice = sel;
            state = TitleState.FadeOut;
        }
    break;

    case TitleState.FadeOut:
        fade_alpha = min(1, fade_alpha + fade_out_speed);

        if (fade_alpha >= 1) {
            if (choice == 1) { game_end(); exit; }

            room_goto(rm_farm);   // ← ПЕРЕХОД В ФЕРМУ
            instance_destroy();
            exit;
        }
    break;
}
''')

open(f'{O}/Draw_64.gml', 'w').write('''/// DRAW GUI: видео + надпись + кнопки + fade (b105)

var gw = display_get_gui_width();
var gh = display_get_gui_height();

draw_clear_alpha(c_black, 1);

// --- Кадр 16:9 вписывается по центру (поля — чёрные) ---
var _sc = min(gw / 1280, gh / 720);
var _vw = 1280 * _sc, _vh = 720 * _sc;
var _vx = (gw - _vw) * 0.5, _vy = (gh - _vh) * 0.5;

var _drawn = false;
var _v = video_draw();
if (_v[0] == 0 && surface_exists(_v[1])) {
    draw_surface_stretched(_v[1], _vx, _vy, _vw, _vh);
    _drawn = true;
}
if (!_drawn) draw_sprite_ext(spr_title_video_0, 0, _vx, _vy, _sc, _sc, 0, c_white, 1);   // пока видео готовится

// --- Надпись MAX FARM: холст 1920x1080 -> кадр ---
var _k = _vw / 1920;
var _la = clamp((t - 30) / 40, 0, 1);   // проявляется после затемнения
draw_sprite_ext(spr_title_logo, 0, _vx + logo_x * _k, _vy + logo_y * _k, _k, _k, 0, c_white, _la);

// --- Кнопки под надписью ---
var _bw = 0;
for (var i = 0; i < array_length(buttons); i++) _bw = max(_bw, dialog_btn_w(buttons[i]));
_bw += 40;
var _bh = DIALOG_BTN_H + 8;
var _cx = _vx + (logo_x + sprite_get_width(spr_title_logo) * 0.5) * _k;
var _by = _vy + (logo_y + sprite_get_height(spr_title_logo)) * _k + 24 * _k + 12;
btn_rects = [];
for (var i = 0; i < array_length(buttons); i++) {
    var _x1 = round(_cx - _bw * 0.5), _y1 = round(_by + i * (_bh + 14));
    var _r = [_x1, _y1, _x1 + _bw, _y1 + _bh];
    array_push(btn_rects, _r);
    if (state != TitleState.FadeIn || fade_alpha < 0.6) {
        draw_set_alpha(0.35);
        draw_set_color(c_black);
        draw_roundrect_ext(_r[0] + 3, _r[1] + 4, _r[2] + 3, _r[3] + 4, 12, 12, false);   // тень
        draw_set_alpha(1);
        scr_dialog_draw_button(_r[0], _r[1], _r[2], _r[3], buttons[i], i == sel);
        if (i == sel) {   // рамка выбранной кнопки
            draw_set_color(make_color_rgb(255, 236, 160));
            draw_roundrect_ext(_r[0] - 3, _r[1] - 3, _r[2] + 3, _r[3] + 3, 14, 14, true);
            draw_roundrect_ext(_r[0] - 2, _r[1] - 2, _r[2] + 2, _r[3] + 2, 13, 13, true);
        }
    }
}

// --- Fade слой ---
if (fade_alpha > 0) {
    draw_set_alpha(fade_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);
}
draw_set_alpha(1);
draw_set_color(c_white);
''')

open(f'{O}/CleanUp_0.gml', 'w').write('/// CLEANUP: b105 — закрыть видео титульного экрана\nvideo_close();\n')
y = open(f'{O}/obj_title_controller.yy').read()
EV = '    {"$GMEvent":"v1","%Name":"","collisionObjectId":null,"eventNum":0,"eventType":12,"isDnD":false,"name":"","resourceType":"GMEvent","resourceVersion":"2.0",},\n'
if '"eventType":12' not in y:
    i = y.index('  ],\n  "managed"'); y = y[:i] + EV + y[i:]; open(f'{O}/obj_title_controller.yy', 'w').write(y)
print('b105 ok')
