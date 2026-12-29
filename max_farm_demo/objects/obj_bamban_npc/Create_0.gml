// ===== МАДАМ БАМБАН — АТЕЛЬЕ «С ИГОЛОЧКИ» (CREATE), b88 =====
// Продавщица (родитель obj_joshua_npc): знакомство при первом входе, потом по E — короткий разговор и витрина.
// Свои ключи знакомства и запаса. Продаёт платья и походный плащ (цены предварительные). Спрайты 32x56 / talk 48x56,
// начало у ступней — тело не смещается при смене ширины.
npc_name        = "Мадам Бамбан";
npc_speaker     = "Бамбан:";
npc_spr_idle    = spr_bamban_idle_down;
npc_spr_talk    = spr_bamban_talk;
npc_portrait    = spr_bamban_portrait_anim;
first_visit_key = "bamban_first_visit_done";
stock_key       = "bamban_inventory";
shop_title      = "АТЕЛЬЕ «С ИГОЛОЧКИ»";
repeat_line     = "Дорогая, вам что-нибудь к лицу? У меня как раз новые фасоны.";
intro_lines = [
    ["Бамбан:", "В лес? В этих туфельках?", "Дорогая, вы с папоротниками на бал собрались?"],
    ["Макс:",   "Я вообще-то за сапогами.", ""],
    ["Бамбан:", "Тогда мы с вами уже прекрасно ладим.", "Пройдитесь до зеркала. Пятка не скользит?"],
];
shop_items = [
    { id: "dress_plum", spr: spr_dress_plum_icon, col: make_color_rgb(150,60,90), name: "Бальное платье", price: 60 },
    { id: "dress_sky", spr: spr_dress_sky_icon, col: make_color_rgb(150,60,90), name: "Небесное платье", price: 45 },
    { id: "dress_meadow", spr: spr_dress_meadow_icon, col: make_color_rgb(150,60,90), name: "Луговое платье", price: 45 },
    { id: "cloak_forest", spr: spr_cloak_forest_icon, col: make_color_rgb(150,60,90), name: "Лесной плащ", price: 55 }
];
event_inherited();
