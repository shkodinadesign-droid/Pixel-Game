// ===== ЯМКА — МАЛЕНЬКАЯ ПЕЩЕРА (STEP), b97 =====
flick += 1;
if (unlock_wait > 0) { unlock_wait -= 1; if (unlock_wait == 0) global.control_locked = false; }
cave_fx_step();
if (pick_t > 0) pick_t -= 1;
var _m = max_side;
if (!instance_exists(_m) || leaving) exit;
var _mx = _m.x + SIDE_BW * 0.5, _feet = _m.y + SIDE_BH;

if (first && _m.on_ground && !global.control_locked) {
    if (--intro_t <= 0) {
        first = false; global.pit_seen = true;
        dialog_seq_start([forest_page("max", ["Ого, под ямкой целая пещерка!", "Что это там блестит?"])], "");
    }
}
// камни: подобрать, коснувшись
for (var i = 0; i < array_length(gems); i++) {
    var g = gems[i];
    if (g.got) continue;
    g.ph += 0.05;
    if (_mx > g.x - 12 && _mx < g.x + 12 && _feet > g.y - 30 && _feet < g.y + 6) {
        g.got = true; global.pit_gems[$ g.key] = battle_day();
        inventory_add(g.kind, 1);
        audio_play_sound(snd_item_pickup, 0, false, 0.8);   // b109
        pick_txt = (g.kind == "ruby") ? "+1 Рубинчик" : "+1 Янтарь"; pick_t = 70; pick_x = g.x; pick_y = g.y - 20;
    }
}
// лестница: стоит у неё — [E] Вылезти; подъём сценой, наверху — назад к ямке в Предлесье
ladder_near = !climb && _m.on_ground && abs(_mx - (LADDER_X + 10)) < 20 && !global.control_locked;
if (ladder_near && keyboard_check_pressed(ord("E"))) { climb = true; _m.frozen = true; }
if (climb) {
    _m.vsp = 0; _m.x = lerp(_m.x, LADDER_X + 3, 0.3); _m.y -= 2;
    if (_m.y < -SIDE_BH - 10) {
        leaving = true;
        global.next_spawn_tag = undefined;
        global.next_spawn_x = variable_global_exists("pit_return_x") ? global.pit_return_x : 1524;
        global.next_spawn_y = variable_global_exists("pit_return_y") ? global.pit_return_y : 717;
        global.spawn_facing = "down";
        global.control_locked = true;
        room_goto(rm_forest_entrance);
    }
}
