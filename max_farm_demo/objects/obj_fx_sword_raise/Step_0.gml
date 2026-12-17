// ===== МАКС ДОСТАЁТ МЕЧ (STEP) =====
t++;
if (instance_exists(obj_max)) { x = obj_max.x; y = obj_max.y; depth = obj_max.depth - 1; }
if (!talk && t >= WAIT) {
    talk = true;
    if (owns_lock) global.control_locked = false;      // диалог сам блокирует управление
    dialog_seq_start(ch2_final_pages(), "ch2_final");
}
if (talk && !instance_exists(obj_ui_dialog_seq)) instance_destroy();
