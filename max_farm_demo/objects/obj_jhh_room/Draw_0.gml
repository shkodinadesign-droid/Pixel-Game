// пока дедушка сидит в кресле — фон без кресла и книги (кресло нарисовано в его кадре)
var _read = instance_exists(obj_jh_grandpa) && obj_jh_grandpa.state == "sit";
draw_sprite(_read ? spr_jhh_room_read : spr_jhh_room, 0, 192, 62);
