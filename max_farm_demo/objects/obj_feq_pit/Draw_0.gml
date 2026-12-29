// ===== ПРЕДЛЕСЬЕ: ЯМКА (DRAW), b97 — из глубины чуть светится мятным, изредка искра =====
draw_sprite(spr_feq_pit, 0, x - 24, y - 15);
gpu_set_blendmode(bm_add);
draw_set_alpha(0.07 + 0.03 * sin(t * 0.04)); draw_set_color(make_color_rgb(110, 220, 190));
draw_ellipse(x - 14, y - 6, x + 14, y + 8, false);
gpu_set_blendmode(bm_normal);
if (spark_t >= 0) {
    var _k = sin(pi * spark_t / 36), _r = (_k > 0.6) ? 2 : 1;
    draw_set_alpha(0.9 * _k); draw_set_color(make_color_rgb(190, 255, 230));
    draw_point(spark_x, spark_y);
    draw_line(spark_x - _r, spark_y, spark_x + _r + 1, spark_y); draw_line(spark_x, spark_y - _r, spark_x, spark_y + _r + 1);
}
draw_set_alpha(1); draw_set_color(c_white);
