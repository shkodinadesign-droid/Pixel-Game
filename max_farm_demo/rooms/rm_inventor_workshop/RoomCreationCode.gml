// rm_inventor_workshop — Creation Code (b85)
// Мастерская изобретателя в нижнем городе: вход у крыльца obj_lt_inventor_house, выход вниз.
room_speed = 60;
instance_activate_all();

if (variable_global_exists("paused"))     global.paused     = false;
if (variable_global_exists("cutscene"))   global.cutscene   = false;
if (variable_global_exists("input_lock")) global.input_lock = false;
