// если сцену прервали — вернуть Макс и управление
if (owns_lock) { global.control_locked = false; with (obj_max) visible = true; }
