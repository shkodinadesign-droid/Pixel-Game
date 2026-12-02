// ===== ДИАЛОГ МАЙЛИ — МАГАЗИН (DRAW GUI) =====

var _speaker, _col, _l1, _l2, _l3;
switch (phase) {
    case 0:
        _speaker = "Майли:";
        _col     = make_color_rgb(80, 180, 120);
        _l1      = "Добро пожаловать в магазин!";
        _l2      = "Для новых посетителей у нас будут скидки!";
        _l3      = "";
        break;
    case 1:
        _speaker = "Макс:";
        _col     = make_color_rgb(255, 210, 100);
        _l1      = "Добрый день! Рада новому знакомству!";
        _l2      = "Хочу тут прикупить у вас новые товары!";
        _l3      = "";
        break;
    case 2:
        _speaker = "Майли:";
        _col     = make_color_rgb(80, 180, 120);
        _l1      = "Посмотрите что у нас есть!";
        _l2      = "У нас большой выбор =)";
        _l3      = "";
        break;
    default:
        _speaker = "";
        _col     = c_white;
        _l1      = ""; _l2 = ""; _l3 = "";
}

// Стандартное окно (scr_dialog_draw_bg)
dialog_draw_simple(_speaker, [_l1, _l2, _l3], btn_label);
