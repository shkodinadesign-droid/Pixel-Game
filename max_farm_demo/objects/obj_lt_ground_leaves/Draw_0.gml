// ===== НИЖНИЙ ГОРОД: ЛИСТЬЯ НА ЗЕМЛЕ (DRAW) — данные в obj_lt_ambient =====
if (!instance_exists(obj_lt_ambient)) exit;
with (obj_lt_ambient) {
    for (var i = 0; i < array_length(leaves); i++) {
        var L = leaves[i];
        if (L.st != "fly") draw_sprite_ext(spr_leaf_dry, L.f, round(L.x), round(L.y), 1, 1, 0, L.col, 1);
    }
}
