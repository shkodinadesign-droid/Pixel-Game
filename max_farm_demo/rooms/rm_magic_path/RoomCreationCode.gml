// rm_magic_path — Creation Code
// Тропа за пещерой: вход слева (из чащи с пещерой) -> поворот -> вниз, к началу леса магии (tools/village/b58_magic_path.py).
room_speed = 60;
instance_activate_all();

if (variable_global_exists("paused"))     global.paused     = false;
if (variable_global_exists("cutscene"))   global.cutscene   = false;
if (variable_global_exists("input_lock")) global.input_lock = false;
