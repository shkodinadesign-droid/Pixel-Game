// ===== ПУФ (CREATE) — первая встреча на тропе в лес магии (rm_magic_path) =====
// Сцена: Макс подходит -> разговор (puf_meet_pages) -> Пуф утаскивает порцию еды и удирает по тропе ->
// Макс догоняет (Пуф бежит рывками и устаёт) -> рядом с ним E: поймала (без меча) -> Пуф сразу отдаёт ту же еду, диалог, убегает.
// Состояние — global.puf {state, stolen}: "" / "flee" / "done". Пока сцена не пройдена, другие враги на тропе не нападают.
puf_init();
if (!variable_struct_exists(global.puf, "stolen_back")) global.puf.stolen_back = "";
if (global.puf.state == "done") { instance_destroy(); exit; }
// путь бегства — по середине каменистой тропы (b64: вправо по рядам 12-13, вниз по колонкам 18-19 через развилку на юг)
route = [[608, 416], [608, 700], [608, 900], [608, 1180], [608, 1400]];
wp = 0; state = "wait"; tt = 0; face = -1;
run_t = 0; tired = 0; hit_t = 0; note_t = 0; leave_a = 1;
anim_t = 0; moving = false;   // кадры: spr_puf_* (Puf_Chase, tools/characters/puf_chase_v1.py), выбор — в Draw по state
if (global.puf.state == "flee") { state = "flee"; wp = 2; x = route[1][0]; y = route[1][1]; }   // вернулась на тропу — Пуф ждёт ниже
depth = -y;
