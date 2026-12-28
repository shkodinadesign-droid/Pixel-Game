// ===== СУНДУК С СОКРОВИЩЕМ (CREATE) — на полянах обычного леса (rm_forest_entrance) =====
// Рисунок GPT, spr_treasure_chest: 0 закрыт, 1 приоткрыт (свет из щели), 2 открыт с золотом.
// [E] рядом — крышка открывается, монеты в копилку. В ПОСЛЕДНЕМ найденном сундуке (какой бы он ни был) — свиток.
// Открытые сундуки запоминаются по месту (global.forest_chests), так что их можно двигать в редакторе комнаты.
forest_episode_init();
if (!variable_global_exists("forest_chests"))       global.forest_chests       = [];
if (!variable_global_exists("forest_scroll_found")) global.forest_scroll_found = false;
chest_key = "chest_" + string(round(x)) + "_" + string(round(y));
// сундуки на опушках чащи с пещерой (rm_mystic_forest, b63): свой ключ (координаты могут совпасть), без свитка, монет больше
is_magic = (room != rm_forest_entrance);
if (is_magic) chest_key = room_get_name(room) + "_" + chest_key;
opened = array_contains(global.forest_chests, chest_key);
// 12-28: автор попросил везде сундук обычного леса (spr_treasure_chest). Пиксельный spr_mf_chest Рощи — выключен (mf = false);
// вернуть: mf = (room == rm_mystic_forest || room == rm_magic_path);
mf = false;
if (mf) sprite_index = spr_mf_chest;
image_speed = 0;
image_index = opened ? (mf ? 3 : 2) : 0;
open_t  = -1;          // >= 0 — идёт анимация открытия
reward  = is_magic ? ((magic_tier(x, y) == 2) ? 30 : 15) : 10;   // монет в сундуке (в глубине леса магии — больше)
coin_t  = 0;           // всплывающая надпись «+10»
coin_txt = "";
depth = -y;
