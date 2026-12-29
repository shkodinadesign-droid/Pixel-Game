// ===== ЕЖОНОК — ЛЕСНОЙ ДРУГ (CREATE), ID MZ_FRIEND_ID (scr_mazagor, scr_hedgehog_pet) =====
// Один экземпляр по состоянию global.mz.friend (ставит mz_room_start): "peek" — у двери хижины,
// "waiting" — ждёт у фонаря на тропе, "homed" — живёт на ферме Макс. В рюкзаке ("carried") экземпляра нет —
// мордочку рисует obj_max (hh_draw_backpack). Мирное существо: понимать его — дар "Голос леса".
mz_init(); hhp_init();
image_speed = 0; image_index = 2;
near = false; leave_t = -1; t = 0;
fade_in = (room == rm_mazagor_hut) ? 0 : 1;     // в хижине — выглядывает у двери
farm = (room == rm_farm && global.mz.friend == "homed");
depth = -y;

// ---------- жизнь на ферме (b80): маршрут по проверенным точкам двора, не через дом, грядки и воду ----------
// узлы — точки ног ежонка; рёбра — прямые отрезки по траве и тропинке
// b86: дорожка вниз мимо колодца к краю фермы (в лес) и к домику с загоном (сено — 14)
NODES = [[MZ_FRIEND_FARM_X, MZ_FRIEND_FARM_Y], [548, 266], [612, 262], [440, 274], [368, 276], [284, 272], [280, 206], [342, 198],
         [462, 400], [540, 520], [560, 640], [566, 716], [HH_PEN_X + 83, 716], [HH_PEN_X + 83, HH_PEN_Y + 116], [HH_PEN_X + 68, HH_PEN_Y + 74]];
EDGES = [[1, 3], [0, 2], [1], [0, 4, 8], [3, 5], [4, 6], [5, 7], [6],
         [3, 9], [8, 10], [9, 11], [10, 12], [11, 13], [12, 14], [13]];
N_BED = 7; N_EDGE = 11; N_PEN = 14;
home_node = function() { return global.hhp.house_built ? N_PEN : 0; };
N_HOME = home_node();
carry = false;                                            // несёт грибы из леса
farm_face = 1; fstate = "idle"; ftimer = irandom_range(40, 120);
route = []; ri = 0; fspeed = 0.6; hold = 0; pet_t = 0; node = N_HOME;

farm_route = function(_from, _to) {                           // поиск в ширину по графу двора
    var _prev = array_create(array_length(NODES), -1), _q = [_from]; _prev[_from] = _from;
    while (array_length(_q) > 0) {
        var _n = _q[0]; array_delete(_q, 0, 1);
        if (_n == _to) break;
        var _e = EDGES[_n];
        for (var i = 0; i < array_length(_e); i++) if (_prev[_e[i]] < 0) { _prev[_e[i]] = _n; array_push(_q, _e[i]); }
    }
    var _r = [], _c = _to;
    while (_c != _from && _c >= 0) { array_insert(_r, 0, _c); _c = _prev[_c]; }
    return _r;
};
farm_go = function(_to, _spd, _then) {
    route = farm_route(node, _to); ri = 0; fspeed = _spd; fstate = "walk"; after = _then;
    if (array_length(route) == 0) { fstate = _then; ftimer = irandom_range(120, 260); }
};
farm_goto_bed = function(_hold) { if (!farm) return; hold = _hold; farm_go(N_BED, 1.2, "dig"); };
pet_start = function() { if (!farm) return; pet_t = 70; fstate = "pet"; audio_play_sound(snd_ui_click, 0, false, 0.6, 0, 1.9); };
after = "idle";

if (farm) {                                                   // безопасное восстановление при входе в комнату
    if (hh_sleep_time()) node = N_HOME;
    else node = global.hhp.house_built ? choose(0, 3, 8, 9, 13, 14) : choose(0, 1, 2, 3, 6, 7);
    x = NODES[node][0]; y = NODES[node][1];
    fstate = hh_sleep_time() ? "sleep" : "idle";
    if (hh_away()) { node = N_EDGE; x = NODES[node][0]; y = NODES[node][1]; fstate = "gone"; }   // в лесу
    depth = -y;
}
