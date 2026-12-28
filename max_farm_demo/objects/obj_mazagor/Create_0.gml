// ===== МАЗАГОР У КОТЛА (CREATE) — rm_mazagor_hut =====
// x,y — левый верх слоёв автора spr_mz_* (интерьер 224,120 = мир 416,182). Общий кадр 0..7, 5 кадров/с, таймер
// не останавливается. Слои: wizard (при разговоре — talk), back, liquid, stir (при разговоре скрыт), front, fire,
// bubbles (во время хлопка — pop), steam; при выдаче дара поверх — gift (8 кадров, ~9 кадров/с, один раз).
// Маска spr_mzh_wiz_mask — корпус котла и место колдуна.
mz_init();
mask_index = spr_mzh_wiz_mask;
depth = -(y + 118);                          // низ котла
t = 0; talking = false; near_player = false;
cx = x + 68; liq_y = y + 76;                 // середина варева
fps_n  = max(1, round(game_get_speed(gamespeed_fps) / 5));   // 5 кадров/с
fx_n   = max(1, round(game_get_speed(gamespeed_fps) / 9));   // вставки pop/gift ~9 кадров/с
sparks = [];
pop_t = -1; brew_t = -1; fly_x = 0; fly_y = 0;
POP_HIT = fx_n * 5 + 18;                     // кадр 5 держится до хлопка
pop_start  = function() { pop_t = 0;  global.control_locked = true; };
brew_start = function() { brew_t = 0; global.control_locked = true; };
