/// CREATE: Title screen controller (MAX FARM)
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
logo_x = 136;
logo_y = 32;

// Кнопки
buttons = ["Играть", "Выход"];
sel = 0;          // выбранная кнопка (клавиатура / наведение мыши)
btn_rects = [];   // [x1, y1, x2, y2] в GUI — считает Draw GUI
choice = -1;      // что нажали: 0 — играть, 1 — выход

// Безопасный индекс джингла (если нет — будет -1)
snd_title_idx = asset_get_index("snd_title_jingle");
played_jingle = false;
