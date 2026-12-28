// ===== ДЕДУШКА ДЖАСТИНА (CREATE) — rm_justin_house (b75) =====
// Сидит в кресле-качалке и читает (spr_gpa_reading, кресло в кадре; x,y — точка кресла, ноги).
// Пока сидит — фон без кресла и книги (spr_jhh_room_read у obj_jhh_room), кресло и книга obj_mz_deco скрыты.
// Иногда встаёт и идёт по точкам path к печи погреться, потом обратно. [E] — разговор (grandpa_pages).
depth = -y;
seat_x = x; seat_y = y;
path = [[268, 420], [268, 442], [392, 442], [392, 312], [592, 312], [592, 238]];
state = "sit";                   // sit / walk / warm
wp = 0; wdir = 1;                // текущая точка пути и направление (1 — к печи, -1 — назад)
face = "down";
timer = irandom_range(1800, 3000);   // сидит 30-50 с
spd = 0.7;
near_player = false; talking = false;
talk_n = 0;
image_speed = 1;
