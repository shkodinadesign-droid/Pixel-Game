// ===== КОНЮШНЯ ДЖАСТИНА И ДЕДУШКИ (CREATE) — rm_village, b76 + Макс у лошадей b77 =====
// Экземпляр — левый верх здания spr_js_stable (288x126). Все позиции от x,y: двигать всю группу этим экземпляром.
// (до b89, без масштаба) Стойло i = 0,1,2 (Белок, Корица, Черныш): центр X = x+66+78*i; лошадь (X-28, y+44); кормушка (X-29, y+100);
// ноги Джастина при ласке (X-26, y+126); ноги Макс: ласка (X-26, y+126), угощение (X-31, y+126).
// Ведро (x, y+102), сено (x+254, y+89).
// b89: конюшня меньше — локальный масштаб SC (эскиз V2). Смещения от x,y — через S(v), люди и сердечко не масштабируются.
ch2_init();
SC = 0.875;
S = function(_v) { return floor(_v * SC + 0.5); };
U = [66, 144, 222];                          // центры стойл в исходных координатах спрайта
HX = [x + S(U[0]), x + S(U[1]), x + S(U[2])];
HORSE_X = [x + S(U[0] - 28), x + S(U[1] - 28), x + S(U[2] - 28)];   // лошадь и зона выбора стойла
PET_X   = [x + S(U[0] - 26), x + S(U[1] - 26), x + S(U[2] - 26)];   // ноги при ласке (Джастин и Макс)
TREAT_X = [x + S(U[0] - 31), x + S(U[1] - 31), x + S(U[2] - 31)];   // ноги Макс при угощении
FEET_Y  = y + S(126);
depth = -FEET_Y;
HORSE_NAME  = ["Белок", "Корица", "Черныш"];
horse_eat   = [spr_js_belok_eat,   spr_js_koritsa_eat,   spr_js_chernysh_eat];
horse_pet   = [spr_js_belok_pet,   spr_js_koritsa_pet,   spr_js_chernysh_pet];
horse_treat = [spr_js_belok_treat, spr_js_koritsa_treat, spr_js_chernysh_treat];
eat_t   = [0, 5 / 8, 10 / 8];                // своя фаза у каждой лошади: начальные кадры 0, 5, 10
petting = -1;                                // какую лошадь сейчас гладит Джастин
DT = 1 / game_get_speed(gamespeed_fps);

// ---- маршрут Джастина ----
ROUTE  = [0, 1, 2, 1];                       // Белок -> Корица -> Черныш -> Корица -> повтор
rk     = 0;
state  = "stand";                            // stand / pet / walk
st_t   = 0;                                  // общий таймер пары (с)
WALK_T = 1.875; PET_T = 2; STAND_T = 1;
jx = PET_X[0]; jy = FEET_Y; jdir = 1; jframe = 0;
here = false;                                // Джастин сейчас во дворе

// ---- Макс у лошади ----
mx_state = "";                               // "" / menu / walk / act
mx_stall = -1;                               // зарезервированное за Макс стойло
mx_kind  = "";                               // pet / apple / carrot
mx_t = 0; mx_paid = false; mx_cool = 0;
mx_x = 0; mx_y = 0; mx_tx = 0; mx_ty = 0;    // левый верх Макс (как у obj_max) и цель
mx_face = "right";
near_stall = -1;

// коллизия: основание здания и стойла с кормушками (без крыши и прозрачного поля), ведро и сено
var _w = instance_create_depth(x, y + S(64), 0, obj_wall);
_w.image_xscale = S(300) / sprite_get_width(spr_wall); _w.image_yscale = (S(120) - S(64)) / sprite_get_height(spr_wall);

justin = instance_create_depth(jx, jy, -jy - 1, obj_js_justin);  justin.owner = id;
maxact = instance_create_depth(0, 0, depth - 1, obj_js_maxact);  maxact.owner = id;

// Джастин во дворе: днём и не когда он ждёт Макс дома («Геройские будни», scr_chapter2)
yard_ok = function() {
    var _h = instance_exists(obj_day_controller) ? obj_day_controller.hour : 12;
    if (_h < 8 || _h >= 19) return false;
    if (ch2_active() && global.ch2.frog_met && global.ch2.justin != "done") return false;
    return true;
};
// стойло занято Джастином: он у него или идёт к нему
justin_at = function(_i) {
    if (!here) return false;
    if (ROUTE[rk] == _i) return true;
    return (state == "walk" && ROUTE[(rk + 1) mod array_length(ROUTE)] == _i);
};
// вернуть Макс управление (любой выход из действия)
max_release = function() {
    if (instance_exists(obj_max) && (mx_state == "walk" || mx_state == "act")) {
        obj_max.x = mx_x; obj_max.y = mx_y; obj_max.visible = true;
        obj_max.direction_facing = mx_face; obj_max.sprite_index = spr_max_idle_right; obj_max.image_index = 0;
        global.control_locked = false;
    }
    mx_state = ""; mx_stall = -1; mx_kind = ""; mx_cool = 20;
};
// выбор в меню (stable_on_event, scr_stable)
max_choose = function(_e) {
    var _s = mx_stall;
    if (_e == "mh_leave" || _s < 0 || !instance_exists(obj_max)) { mx_state = ""; mx_stall = -1; mx_cool = 15; return; }
    var _kind = string_delete(_e, 1, 3);
    var _item = (_kind == "apple") ? ITEM_APPLE : ((_kind == "carrot") ? ITEM_CARROT : "");
    if (_item != "" && inventory_get_amount(_item) <= 0) {
        mx_state = ""; mx_stall = -1; mx_cool = 15;
        dialog_seq_start([forest_page("max", [_kind == "apple" ? "Ой, яблок у меня нет." : "Ой, моркови у меня нет.",
                                              _kind == "apple" ? "Можно собрать на ферме, в саду." : "Можно вырастить на ферме."])], "");
        return;
    }
    if (justin_at(_s)) { mx_state = ""; mx_stall = -1; mx_cool = 15; return; }
    mx_kind = _kind;
    mx_x = obj_max.x; mx_y = obj_max.y;
    mx_tx = (_kind == "pet" ? PET_X[_s] : TREAT_X[_s]) - 16; mx_ty = FEET_Y - 48;
    mx_face = "right";
    global.control_locked = true;
    obj_max.visible = false;                 // Макс рисует obj_js_maxact — одна фигура
    mx_state = "walk";
};
