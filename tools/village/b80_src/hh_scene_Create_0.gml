// ===== РЮКЗАК И ЕЖОНОК: СЦЕНЫ (CREATE) — b80, scr_hedgehog_pet =====
// mode: "gift" — над Макс поднимается иконка рюкзака (подарок лесника, управление не трогаем);
// "pickup" — у хижины Мазагора Макс приседает, ставит рюкзак, ежонок сам забирается внутрь, Макс надевает рюкзак;
// "release_wait" — на ферме ждём, пока Макс подойдёт к крыльцу и управление свободно;
// "release" — Макс ставит рюкзак, ежонок вылезает, обнюхивает траву, пробегает по двору и возвращается.
// Пока идёт pickup/release, Макс скрыта — её рисует сцена (spr_max_crouch 64x64, origin 16,8 — та же точка, что левый верх 32x48).
mode = ""; t = 0;
friend_x = 0; friend_y = 0;
hx = 0; hy = 0; hz = 0; hflip = 1; hframe = 2;   // ежонок в сцене (ноги, высота прыжка)
bag_x = 0; bag_y = 0; bag_frame = -1;            // рюкзак на земле (-1 — не виден)
mx = 0; my = 0; mflip = 1; mframe = 1; mvis = false;
loop = []; li = 0; T_HOP = 0; seg_t = 0;
owns_lock = false;

scene_init = function(_m) {
    mode = _m; t = 0;
    if (_m == "pickup" || _m == "release") {
        var _p = instance_find(obj_max, 0);
        if (_p == noone) { instance_destroy(); return; }
        global.control_locked = true; owns_lock = true;
        mx = _p.x; my = _p.y;
        var _tx = (_m == "pickup") ? friend_x : MZ_FRIEND_FARM_X;
        mflip = (_tx >= mx + 16) ? 1 : -1;                         // лицом к ежонку / к крыльцу
        with (_p) { visible = false; direction_facing = (other.mflip > 0) ? "right" : "left";
                    sprite_index = (other.mflip > 0) ? spr_max_idle_right : spr_max_idle_left; image_index = 0; }
        depth = _p.depth - 1;
        mvis = true; mframe = 0;
        bag_x = mx + 16 + mflip * 22; bag_y = my + 48;
        if (_m == "pickup") { hx = friend_x; hy = friend_y; with (obj_mz_friend) visible = false; }
        else { hx = bag_x; hy = bag_y - 2; }
    }
};
