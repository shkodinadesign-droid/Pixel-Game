// ===== ЛЕСНИК (CREATE) — дом лесника rm_forester_house =====
// При первом заходе заговаривает сам (forester_pages, scr_forest_episode): лес дальше опасен, будь готова к бою,
// дарит снадобье подорожника -> событие forester_gift. Рисунок автора b73: пьёт чай у ковра (spr_fr_tea, 4 кадра/с),
// пока говорит — статичный spr_fr_keeper; портрет в диалоге — spr_forester_face.
forest_episode_init();
depth = -bbox_bottom;
image_speed = 1;
talking = false;
near_player = false;
greet_wait  = 40;                        // пауза после входа, прежде чем лесник заговорит
