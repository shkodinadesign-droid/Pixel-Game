// ===== ЛЯГУШОНОК С ПРЫГ-ПЕЧЕНЬЕМ (CREATE) — начало чащи с пещерой (rm_mystic_forest, у входа из леса 330,815), до тропы в лес магии =====
// Макс идёт по тропе -> лягушонок выпрыгивает из кустов -> разговор -> Макс ест печенье (искорки) ->
// «ноги сами бегут» -> подсказка «Shift - бег» -> лягушонок упрыгивает. global.run_unlocked = true.
if (run_unlocked()) { instance_destroy(); exit; }
state = "hidden"; tt = 0; t = 0; room_t = 0;
spot_x = x; spot_y = y;           // где встанет на тропе
hide_x = x + 24; hide_y = y - 70; // откуда выпрыгнет (кусты над тропой)
x = hide_x; y = hide_y; z = 0; hint_t = 0; spr = spr_frog_idle_down; face_right = false;
depth = -y;
