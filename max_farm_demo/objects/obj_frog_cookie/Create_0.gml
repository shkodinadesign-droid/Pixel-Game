// ===== ЛЯГУШОНОК С ПРЫГ-ПЕЧЕНЬЕМ (CREATE) — начало чащи с пещерой (rm_mystic_forest, у входа из леса 330,815), до тропы в лес магии =====
// Макс идёт по тропе -> лягушонок выпрыгивает из кустов -> разговор -> Макс ест печенье (искорки) ->
// «ноги сами бегут» -> подсказка «Shift - бег» -> лягушонок упрыгивает. global.frog_cookie_eaten = true (run_unlocked()).
if (run_unlocked()) { instance_destroy(); exit; }
state = "hidden"; tt = 0; t = 0; room_t = 0;
spot_x = x; spot_y = y;           // где встанет на тропе
hide_x = x + 24; hide_y = y - 70; // откуда выпрыгнет (кусты над тропой)
z = 0; hint_t = 0; spr = spr_frog_idle_down; face_right = false;
// 12-28: лягушонок сразу виден и ждёт Макс; 12-29 — у камня со знаком (obj_mf_rune), а не у входа в Рощу
state = "wait"; wait_x = x; wait_y = y;
depth = -y;
