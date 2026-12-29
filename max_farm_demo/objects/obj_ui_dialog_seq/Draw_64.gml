// ===== ДИАЛОГ ИЗ НЕСКОЛЬКИХ СТРАНИЦ (DRAW GUI) =====

if (array_length(pages) == 0) exit;
if (layout_page != page) seq_layout();
var _p = pages[page];

// Портрет справа: Макс — её портрет, лягушонок — спрайт лягушонка (масштаб 2:1, целый)
var _spr = spr_max_portrait;
switch (_p.who) {
    case "frog":   _spr = spr_frog_idle_down;          break;
    case "maggie": _spr = spr_grandma_maggie_portrait; break;
    case "jack":   _spr = spr_joe_portrait_anim;       break;   // Джо
    case "keeper": _spr = spr_keeper_portrait;         break;
    case "clay":   _spr = spr_clay_guardian_portrait;  break;
    case "sign":   _spr = -1;                          break;   // надпись / сообщение — без портрета
    case "tish":   _spr = spr_tish;                    break;   // Тиш — временный спрайт
    case "doctor": _spr = spr_doctor_portrait_anim;    break;   // доктор -> гладкий spr_doctor_face
    case "justin": _spr = spr_justin_portrait;         break;   // Джастин -> гладкий spr_justin_face
    case "smith":    _spr = spr_smith_portrait_anim;    break;   // кузнец (нижняя часть города)
    case "inventor": _spr = spr_inventor_portrait_anim; break;   // изобретатель
    case "bear":     _spr = spr_bear_portrait;          break;   // медвежонок (голова из spr_lt_honey_kiosk)
    case "mau":      _spr = spr_mau_portrait;       break;   // кот Мау -> гладкий spr_mau_face
    case "puf":      _spr = spr_puf_portrait;       break;   // совёнок Пуф -> spr_puf_face
    case "gilbert":  _spr = spr_gilbert_portrait;   break;   // Гилберт -> spr_gilbert_face
    case "shish":    _spr = spr_shish_portrait;     break;   // Шиш -> spr_shish_face (12-21)
    case "forester": _spr = spr_forester_face;      break;
    case "grandpa":  _spr = spr_gpa_face;           break;   // дедушка Джастина — портрет автора 112x112 (b75)
    case "wizard":   _spr = spr_wizard_face;        break;   // Мазагор — портрет автора 112x112 (b71)
    case "wizard_x": _spr = spr_wizard_face;        break;
    case "voice":    _spr = -1;                     break;   // голос неизвестно чей — без портрета
    case "owl":      _spr = spr_feq_owl_bird;       break;   // сова Предлесья (b96)
    case "mfqwood_moth":  _spr = spr_mfqwood_moth;  break;   // Фитиль (b98)
    case "mfqwood_otter": _spr = spr_mfqwood_otter; break;   // Лунка (b98)
    case "hedgehog": _spr = spr_hedgehog;           break;   // ежонок (кадр 3 — принюхивается)   // лесник — портрет автора 112x112, 6 кадров (forester_v2)
}
var _pframe = (_p.who == "jack") ? (current_time div 250) mod sprite_get_number(_spr) : 0;   // Джо — анимированный портрет продавца семян
if (variable_struct_exists(_p, "face")) _pframe = _p.face;                                   // выражение лица на этой странице (Тиш)

// Стандартное окно: рамка, имя, портрет, текст с переносами, кнопка (scr_dialog_draw_bg)
dialog_draw_simple(_p.speaker, _p.lines, btn_label, _spr, _pframe);
