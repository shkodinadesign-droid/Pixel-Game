// ===== ЛЕСНИК У КАМИНА (CREATE) =====
// Дом лесника rm_forester_house (b69). При первом заходе заговаривает сам (forester_pages, scr_forest_episode):
// лес дальше опасен, будь готова к бою, дарит снадобье подорожника -> событие forester_gift.
// Рисунок автора v2 (tools/characters/forester_v2.py): spr_forester_idle (кадр 1 — моргание),
// spr_forester_talk — жест на его репликах (у страницы поле gesture), портрет spr_forester_face.
forest_episode_init();
depth = -bbox_bottom;
image_speed = 0; image_index = 0;
blink_t = irandom_range(120, 260);       // до следующего моргания (кадров)
talking = false; gesture = 0;
near_player = false;
greet_wait  = 40;                        // пауза после входа, прежде чем лесник заговорит
