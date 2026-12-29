// ===== РОЩА: КВЕСТ «ЛУННАЯ ТРОПА» (Фитиль и Лунка), b98 =====
// Новый ресурс Script. Для регистрации портретов, обработчика завершения
// диалогов, рецепта и чтения сохранений см. Quest_RU.md.
function mfqwood_init() {
    if (!variable_global_exists("mfqwood_stage")) global.mfqwood_stage = 0;
    if (!is_real(global.mfqwood_stage)) global.mfqwood_stage = 0;
    global.mfqwood_stage = clamp(floor(global.mfqwood_stage), 0, 4);
    global.mfqwood_recipe = (global.mfqwood_stage == 4);
}

function mfqwood_has_key() {
    mfqwood_init();
    return global.mfqwood_stage == 2 || global.mfqwood_stage == 3;
}

function mfqwood_finish(_ev) {
    if (room != rm_mystic_forest) return;
    mfqwood_init();
    var _was = global.mfqwood_stage;
    switch (_ev) {
        case "mfqwood_moth_done":  if (_was == 0) global.mfqwood_stage = 1; break;
        case "mfqwood_otter_done": if (_was == 1) global.mfqwood_stage = 2; break;
        case "mfqwood_lake_done":  if (_was == 2) global.mfqwood_stage = 3; break;
        case "mfqwood_stump_done": if (_was == 3) global.mfqwood_stage = 4; break;
    }
    mfqwood_init();
    // После изменения этапа можно вызвать уже существующий механизм сохранения.
    // Ни ключ, ни листок не занимают ячейку. Никакой выдачи выпечки при чтении.
}

function mfqwood_free() {
    if (room != rm_mystic_forest || !instance_exists(obj_max)) return false;
    if (global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) return false;
    if (variable_global_exists("cutscene") && global.cutscene) return false;
    if (variable_global_exists("paused") && global.paused) return false;
    if (variable_global_exists("input_lock") && global.input_lock) return false;
    if (variable_global_exists("side_view") && global.side_view) return false;
    if (instance_exists(obj_frog_cookie)) {
        var _frog = instance_find(obj_frog_cookie, 0);
        if ((_frog.state == "wait" || _frog.state == "hidden") &&
            point_distance(max_fx(), max_fy(), _frog.x, _frog.y) < 170) return false;
    }
    return true;
}

function mfqwood_note(_first) {
    var _pages = [];
    if (_first) array_push(_pages, mz_note("Секрет пня", [
        "Ключ повернулся. Внутри лежит листок из бабушкиной тетради."
    ]));
    array_push(_pages, mz_note("Из тетради Сони", [
        "Лунная булочка",
        "На две булочки возьми горсть муки, немного молока, щепотку дрожжей и ложку мёда.",
        "Дай тесту подняться, сверни два полумесяца и испеки до золотистой корочки."
    ]));
    array_push(_pages, mz_note("Из тетради Сони", [
        "Макс, если читаешь это, значит, Лунка тебе доверилась.",
        "Одну булочку оставь ей у воды. И помни, она всегда просит вторую!",
        "Обнимаю, бабушка Соня"
    ]));
    dialog_seq_start(_pages, _first ? "mfqwood_stump_done" : "", false, _first ? "Запомнить" : "Закрыть");
}

function mfqwood_talk(_id) {
    mfqwood_init();
    var _s = global.mfqwood_stage;
    if (_id == 3 && _s >= 3) {
        mfqwood_note(_s == 3);
        return;
    }
    if (_id == 0 && _s == 0) {
        dialog_seq_start([forest_page("mfqwood_moth", [
            "Макс, у меня один огонёк в воде застрял. Я за ним, да крылья мокнут!",
            "Спроси у Лунки. Она выдра, ей проще."
        ])], "mfqwood_moth_done");
        return;
    }
    if (_id == 1 && _s == 1) {
        dialog_seq_start([forest_page("mfqwood_otter", [
            "Поймала я твой огонёк, а в лапках ключ! Держи.",
            "Видишь, что за домик в озере отражается?"
        ])], "mfqwood_otter_done");
        return;
    }
    if (_id == 2 && _s == 2) {
        dialog_seq_start([forest_page("max", [
            "У домика окошко в форме месяца. Я видела такое в старом пне на востоке!",
            "Вдруг ключ подойдёт?"
        ])], "mfqwood_lake_done");
        return;
    }
    // Повторное или раннее обращение. Задание не продвигается.
    var _hint = [
        "Сначала поговорю с Фитилём. Он похож на мотылька.",
        "Нужна Лунка. Где тут выдра с ключом?",
        "Загляну в воду. Там должно быть отражение домика.",
        "Где же пень с дверцей?",
        "Я могу перечитать бабушкину записку у старого пня."
    ];
    dialog_seq_start([forest_page("max", [_hint[_s]])], "");
}
