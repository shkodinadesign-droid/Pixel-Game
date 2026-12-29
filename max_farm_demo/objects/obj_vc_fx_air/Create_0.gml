// ===== ДЕРЕВНЯ: ФЛАЖКИ НА ВЕТРУ, ЛЕТЯЩИЕ ЛИСТЬЯ (CREATE), b90 — листья как в Нижнем городе (obj_lt_ambient) =====
// Флажки над мостом (92,322): гирлянда колышется волной, концы на фонарях неподвижны; при порыве — сильнее.
// Листья лежат у дорожек и под деревьями; раз в 12-25 с порыв подхватывает 1-3 листа: сдвиг -> подъём -> вращение -> дуга.
depth = -1500;
FLX = 92; FLY = 322; FLW = sprite_get_width(spr_vc_bridge_flags); FLH = sprite_get_height(spr_vc_bridge_flags);
with (obj_mz_deco) if (sprite_index == spr_vc_bridge_flags) visible = false;   // рисуем сами, с волной
t = 0;
gust_t = irandom_range(720, 1500); gust_dir = 1; gust_boost = 0;
var _pts = [[330, 300], [430, 296], [600, 340], [640, 470], [880, 520], [940, 560], [1110, 520], [1300, 540], [1500, 520],
            [520, 430], [300, 560], [700, 700], [960, 700], [1200, 300], [1450, 330], [60, 430], [330, 452], [1000, 250]];
leaves = [];
for (var i = 0; i < array_length(_pts); i++)
    array_push(leaves, { x: _pts[i][0] + irandom_range(-6, 6), y: _pts[i][1] + irandom_range(-4, 4), gy: 0, st: "ground",
                         f: choose(0, 2), col: choose(make_color_rgb(214, 160, 80), make_color_rgb(165, 160, 80), c_white),
                         vx: 0, vy: 0, t: 0, off: false });
