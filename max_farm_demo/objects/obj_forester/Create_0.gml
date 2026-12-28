// ===== ЛЕСНИК У КАМИНА (CREATE) =====
// Дом лесника rm_forester_house (b69). При первом заходе заговаривает сам (forester_pages, scr_forest_episode):
// лес дальше опасен, будь готова к бою, дарит снадобье подорожника -> событие forester_gift.
// Спрайт временный (tools/characters/forester_v1_art.py) — заменить рисунком.
forest_episode_init();
depth = -bbox_bottom;
image_speed = 1;
near_player = false;
greet_wait  = 40;                        // пауза после входа, прежде чем лесник заговорит
