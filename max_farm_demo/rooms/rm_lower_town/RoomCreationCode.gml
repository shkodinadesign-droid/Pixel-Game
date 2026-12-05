// rm_lower_town — Creation Code
// Нижний город: дом изобретателя, лечебница, кузница, медовая лавка. Вход сверху — из центра деревни.
room_speed = 60;
instance_activate_all();

if (variable_global_exists("paused"))     global.paused     = false;
if (variable_global_exists("cutscene"))   global.cutscene   = false;
if (variable_global_exists("input_lock")) global.input_lock = false;
