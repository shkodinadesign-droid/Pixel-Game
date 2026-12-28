// ===== ЕЖОНОК — ЛЕСНОЙ ДРУГ (CREATE), ID MZ_FRIEND_ID (scr_mazagor) =====
// Один экземпляр по состоянию global.mz.friend: "peek" — у двери хижины, "waiting" — ждёт у фонаря на тропе,
// "tamed" — живёт у дома Макс на ферме (ставит mz_room_start). Мирное существо: понимать его — дар "Голос леса".
mz_init();
image_speed = 0; image_index = 2;
near = false; leave_t = -1; t = 0;
fade_in = (room == rm_mazagor_hut) ? 0 : 1;     // в хижине — выглядывает у двери
depth = -y;
