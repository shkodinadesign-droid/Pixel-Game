// ===== ПЧЁЛЫ У МЕДОВОЙ ЛАВКИ (CREATE) =====
// 2-3 пчелы с разным стартом: одна кружит у вывески с сотами, другая летает от баночек к цветку у порога,
// зависает и возвращается, третья (иногда) петляет слева у лавки. Окошко и мордочка медвежонка не заслоняются.
// Точки — от лавки (obj_lt_honey_kiosk, низ по центру; спрайт 87x75, начало 43,74).
var _k = instance_find(obj_lt_honey_kiosk, 0);
var _kx = (_k != noone) ? _k.x : 960, _ky = (_k != noone) ? _k.y : 690;
var _lx = _kx - 43, _ly = _ky - 74;                    // левый верх лавки
sign_x   = _lx + 78; sign_y   = _ly + 40;              // вывеска с сотами (справа)
flower_x = _lx + 11; flower_y = _ly + 58;              // цветок у порога (слева внизу), над ним
jars_x   = _lx + 14; jars_y   = _ly + 46;              // баночки (левый край прилавка), снаружи окошка
depth = -_ky - 2;                                      // перед лавкой
bees = [
    { kind: "sign",   t: irandom(300), x: sign_x, y: sign_y, face: 1, ph: random(6.28) },
    { kind: "flower", t: -irandom_range(30, 120), x: jars_x, y: jars_y, face: -1, st: 0, st_t: 60, ph: random(6.28) },
];
if (irandom(2) > 0) array_push(bees, { kind: "loop", t: -irandom_range(120, 300), x: _lx - 10, y: _ly + 50, face: 1, ph: random(6.28) });
