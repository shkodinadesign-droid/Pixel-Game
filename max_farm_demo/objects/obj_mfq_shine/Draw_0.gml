// ===== ФЕРМА: ОТБЛЕСК НА ОКНАХ (DRAW), b94 =====
// строка полосы — два треугольника ровно по пикселям [x, x+w) x [y, y+1)
var mfq_quad = function(_x, _y, _w, _a) {
    draw_primitive_begin(pr_trianglelist);
    draw_vertex_color(_x, _y, c_white, _a); draw_vertex_color(_x + _w, _y, c_white, _a); draw_vertex_color(_x, _y + 1, c_white, _a);
    draw_vertex_color(_x + _w, _y, c_white, _a); draw_vertex_color(_x + _w, _y + 1, c_white, _a); draw_vertex_color(_x, _y + 1, c_white, _a);
    draw_primitive_end();
};
if (!(!instance_exists(obj_day_controller) || (obj_day_controller.hour >= 6 && obj_day_controller.hour < 20))) exit;
draw_set_color(c_white);
for (var i = 0; i < array_length(rects); i++) {
    var _st = timers[i];
    if (_st < 0) continue;
    var R = rects[i], _w = R[2], _h = R[3];
    var _s = -_h * 0.6 + (_w + _h * 1.2) * _st / 46;                 // полоса идёт слева направо, наклон 0.6
    for (var r = 0; r < _h; r++) {
        var _c = floor(_s + (_h - r) * 0.6);
        var _a = clamp(_c, 0, _w), _b = clamp(_c + 3, 0, _w);
        if (_b > _a) mfq_quad(R[0] + _a, R[1] + r, _b - _a, 0.34);
        var _a2 = clamp(_c + 6, 0, _w), _b2 = clamp(_c + 7, 0, _w);
        if (_b2 > _a2) mfq_quad(R[0] + _a2, R[1] + r, _b2 - _a2, 0.22);
    }
}
draw_set_alpha(1);
