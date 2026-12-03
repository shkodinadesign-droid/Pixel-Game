// ===== СУНДУК С СОКРОВИЩЕМ (CREATE) — на полянах обычного леса (rm_forest_entrance) =====
// Рисунок GPT, spr_treasure_chest: 0 закрыт, 1 приоткрыт (свет из щели), 2 открыт с золотом.
// [E] рядом — крышка открывается, монеты в копилку. В ПОСЛЕДНЕМ найденном сундуке (какой бы он ни был) — свиток.
// Открытые сундуки запоминаются по месту (global.forest_chests), так что их можно двигать в редакторе комнаты.
forest_episode_init();
if (!variable_global_exists("forest_chests"))       global.forest_chests       = [];
if (!variable_global_exists("forest_scroll_found")) global.forest_scroll_found = false;
chest_key = "chest_" + string(round(x)) + "_" + string(round(y));
opened = array_contains(global.forest_chests, chest_key);
image_speed = 0;
image_index = opened ? 2 : 0;
open_t  = -1;          // >= 0 — идёт анимация открытия
reward  = 10;          // монет в сундуке
coin_t  = 0;           // всплывающая надпись «+10»
coin_txt = "";
depth = -y;
