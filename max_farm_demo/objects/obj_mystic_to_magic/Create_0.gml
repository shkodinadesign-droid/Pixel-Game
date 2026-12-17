// ===== ИЗ ЧАЩИ С ПЕЩЕРОЙ ДАЛЬШЕ — В ЛЕС МАГИИ (тропа за пещерой, переход шагом вправо) =====
// Первая вылазка: проход открыт только при полной подготовке (prep_gate, scr_chapter2) — иначе Макс называет,
// чего не хватает, и остаётся. Потом — без проверок. Тропа и стены — tools/village/b58_magic_path.py.
door_init(1762, 384, 1792, 448, "right", rm_magic_path, MAGIC_PATH_SPAWN_X, MAGIC_PATH_SPAWN_Y, function() { return prep_gate(); });
