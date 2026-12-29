// rm_bamban_shop — Creation Code (b88)
// Ателье Мадам Бамбан в нижнем городе: вход у двери obj_lt_bamban_door, выход вниз.
room_speed = 60;
instance_activate_all();

if (variable_global_exists("paused"))     global.paused     = false;
if (variable_global_exists("cutscene"))   global.cutscene   = false;
if (variable_global_exists("input_lock")) global.input_lock = false;
