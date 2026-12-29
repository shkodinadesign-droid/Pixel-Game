// ===== ЕЖОНОК (STEP) =====
t++; depth = -y;
if (fade_in < 1) fade_in = min(1, fade_in + 0.03);
near = false;

if (!farm) {                                                  // ---------- в лесу: у двери хижины / у фонаря ----------
    image_index = ((t div 40) mod 4 == 0) ? 3 : 2;            // принюхивается
    if (!instance_exists(obj_max)) exit;
    near = point_distance(x, y, max_fx(), max_fy()) < 44;
    if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice)) exit;
    if (keyboard_check_pressed(ord("E"))) hh_forest_talk();
    exit;
}

// ---------- на ферме: живёт во дворе ----------
var _bed = global.hhp.bed_state;
N_HOME = home_node();
// b86: после обеда — в лес за грибами (убегает за край фермы), в 17:00 возвращается и несёт грибы к дому
var _away = hh_away();
if (_away && fstate != "gone" && !(fstate == "walk" && after == "gone")) { carry = false; farm_go(N_EDGE, 1.2, "gone"); }
if (fstate == "gone") {
    near = false;
    if (!_away) { node = N_EDGE; x = NODES[node][0]; y = NODES[node][1]; carry = true; farm_go(N_HOME, 1.2, "idle"); }
    exit;
}
if (carry && fstate != "walk") carry = false;
switch (fstate) {
    case "walk":
        if (ri >= array_length(route)) { fstate = after; ftimer = (after == "dig") ? hold : irandom_range(90, 240); break; }
        var _g = NODES[route[ri]], _d = point_distance(x, y, _g[0], _g[1]);
        if (_d <= fspeed) { x = _g[0]; y = _g[1]; node = route[ri]; ri++; }
        else { x += (_g[0] - x) / _d * fspeed; y += (_g[1] - y) / _d * fspeed; if (abs(_g[0] - x) > 0.5) farm_face = sign(_g[0] - x); }
        image_index = 1 + (t div (fspeed > 1 ? 5 : 8)) mod 4;
        break;
    case "pet":                                               // радуется: два прыжка и сердечко
        pet_t--; image_index = 2;
        if (pet_t <= 0) { fstate = "idle"; ftimer = 60; }
        break;
    case "sleep":                                             // клубочком в тёплом уголке
        image_index = 0;
        if (!hh_sleep_time()) { fstate = "idle"; ftimer = 30; }
        break;
    default:                                                  // idle / sniff / sit / curl / dig / nose (у готового гриба)
        ftimer--;
        if (fstate == "sniff" || fstate == "nose") image_index = ((t div 10) mod 2) ? 3 : 2;
        else if (fstate == "dig")  image_index = 3 + (t div 4) mod 2;
        else if (fstate == "curl") image_index = 0;
        else image_index = 2;
        if (ftimer > 0) break;
        // следующее дело — немного случайно, чтобы жизнь не была синхронной
        if (hh_sleep_time()) { if (node == N_HOME) fstate = "sleep"; else farm_go(N_HOME, 0.6, "sleep"); break; }
        if (global.hhp.bed_made && _bed != "empty" && random(1) < 0.6) {
            if (node == N_BED) { fstate = (_bed == "ready") ? "nose" : "sniff"; ftimer = irandom_range(200, 420); }
            else farm_go(N_BED, 0.6, (_bed == "ready") ? "nose" : "sniff");
            break;
        }
        var _r = random(1);
        if (_r < 0.45) {
            var _e = EDGES[node], _to = _e[irandom(array_length(_e) - 1)];
            if (random(1) < 0.3) _to = irandom(array_length(NODES) - 1);
            farm_go(_to, 0.6, choose("idle", "sniff"));
        }
        else if (_r < 0.65) { fstate = "sniff"; ftimer = irandom_range(90, 200); }
        else if (_r < 0.82) { fstate = "sit";   ftimer = irandom_range(120, 300); }
        else if (_r < 0.92) { fstate = "curl";  ftimer = irandom_range(200, 400); }
        else if (global.hhp.bed_made) farm_go(N_BED, 0.6, "sniff");
        else { fstate = "sit"; ftimer = 120; }
        break;
}

// ---------- E рядом: Погладить / Поговорить / Грибница ----------
if (!instance_exists(obj_max)) exit;
var _md = point_distance(x, y, max_fx(), max_fy());
near = _md < 40;
with (obj_mycelium) if (point_distance(x, y - 2, max_fx(), max_fy()) < _md) other.near = false;   // грибница ближе — подсказка у неё
if (!near || global.control_locked || instance_exists(obj_ui_dialog_seq) || instance_exists(obj_ui_choice) || instance_exists(obj_hh_scene)) exit;
if (!keyboard_check_pressed(ord("E"))) exit;
if (fstate == "sleep") { dialog_seq_start([mz_note("", ["Ежонок сладко сопит клубочком.", "Не будем будить."])], ""); exit; }
var _o = ["Погладить", "Поговорить"], _e = ["hh_pet", "hh_talk"];
if (global.hhp.bed_made) { array_push(_o, "Грибница"); array_push(_e, "hh_bed"); }
if (!global.hhp.house_built && inventory_get_amount("kit_pen") > 0) { array_push(_o, "Поселить в домик"); array_push(_e, "hh_house_build"); }   // b86
array_push(_o, "Пока"); array_push(_e, "");
mz_choice("Ежонок", "", _o, _e);
