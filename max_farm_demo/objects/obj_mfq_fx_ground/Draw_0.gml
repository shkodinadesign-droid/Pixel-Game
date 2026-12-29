// ===== ФЕРМА: ЛИСТЬЯ НА ЗЕМЛЕ (DRAW), b94 — над землёй и грядками, под тенью Макс =====
if (!instance_exists(obj_mfq_fx_air)) exit;
with (obj_mfq_fx_air) for (var i = 0; i < array_length(leaves); i++) {
    var L = leaves[i];
    if (L.st == "ground" || L.st == "slide") draw_sprite_ext(spr_leaf_dry, L.f, round(L.x), round(L.y), 1, 1, 0, L.col, 1);
}
