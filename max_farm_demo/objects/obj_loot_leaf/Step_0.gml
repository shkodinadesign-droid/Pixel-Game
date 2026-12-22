t++;
if (!visible || !instance_exists(obj_max)) exit;
if (point_distance(x, y, max_fx(), max_fy()) < 18) max_pickup_start(id);
