// ===== ЦЕНТР ДЕРЕВНИ V2 (STEP): Макс за фонтаном — верх фонтана полупрозрачный =====
if (!instance_exists(fountain) || !instance_exists(obj_max)) exit;
var _fx = max_fx(), _fy = max_fy();
var _behind = _fx > 903 && _fx < 1017 && _fy > 349 && _fy < 421;
fountain.image_alpha = lerp(fountain.image_alpha, _behind ? 0.55 : 1, 0.2);
