// ===== ДЖАСТИН ДОМА: ЧИСТИТ ПОДКОВУ У КОВРА (CREATE) =====
// Рисунок автора b74: spr_jh_polish (8 кадров, 4 кадра/с), x,y — ноги; пока идёт разговор — spr_jh_justin.
// «Геройские будни»: Макс заходит рассказать о приключении — Джастин заговаривает сам (justin_home_pages,
// scr_chapter2), в конце советует поливалки изобретателя и доктора -> событие ch2_justin_home.
ch2_init(); forest_episode_init();
depth = -bbox_bottom;
image_speed = 1;
talking = false;
near_player = false;
greet_wait  = 40;                        // пауза после входа, прежде чем Джастин заговорит
