// ===== ГЛАДКИЙ ТЕКСТ (2026-12-02) =====
// В игре сглаживание текстур выключено (gpu_set_texfilter(false) в obj_camera) — так пиксель-арт остаётся чётким.
// Но буквы без сглаживания выходят «лесенкой», а на дробных координатах (выравнивание по центру) ещё и искажаются.
// Поэтому весь текст рисуется через text_draw / text_draw_ext: на время одной надписи сглаживание включается,
// потом возвращается как было. Шрифты — SDF (гладкие при любом увеличении, в т.ч. на Retina).

// Шрифты SDF (sdfSpread 8) рисуются со сдвигом влево-вверх: по скриншотам 12-04 — ~9 px влево и ~6 px вверх
// (кнопки, имя на бирке, текст у рамки). Поправка здесь — для всех надписей сразу.
#macro TEXT_SDF_DX 9
#macro TEXT_SDF_DY 6

function text_draw(_x, _y, _s)
{
    var _f = gpu_get_texfilter();
    gpu_set_texfilter(true);
    draw_text(_x + TEXT_SDF_DX, _y + TEXT_SDF_DY, _s);
    gpu_set_texfilter(_f);
}

function text_draw_ext(_x, _y, _s, _sep, _w)
{
    var _f = gpu_get_texfilter();
    gpu_set_texfilter(true);
    draw_text_ext(_x + TEXT_SDF_DX, _y + TEXT_SDF_DY, _s, _sep, _w);
    gpu_set_texfilter(_f);
}
