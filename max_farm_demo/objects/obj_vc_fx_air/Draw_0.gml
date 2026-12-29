// ===== ДЕРЕВНЯ: ФЛАЖКИ И ЛЕТЯЩИЕ ЛИСТЬЯ (DRAW) =====
// флажки: по столбцу в 1 px, сдвиг по Y волной; у концов (фонари) — ноль, в середине — до 2 px (при порыве — до 3)
var _amp = 1.6 + (gust_boost / 60) * 1.4;
for (var c = 0; c < FLW; c++) {
    var _m = sin(pi * c / (FLW - 1));
    var _dy = round(sin(t * 0.09 + c * 0.16) * _amp * _m);
    draw_sprite_part(spr_vc_bridge_flags, 0, c, 0, 1, FLH, FLX + c, FLY + _dy);
}
for (var i = 0; i < array_length(leaves); i++) {
    var L = leaves[i];
    if (L.st == "fly") draw_sprite_ext(spr_leaf_dry, L.f, round(L.x), round(L.y), 1, 1, 0, L.col, 1);
}
