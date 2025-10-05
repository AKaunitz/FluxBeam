
visible = false;


sprite_index = -1;


fired = false;


msg_sprite = -1;


trigger_radius = 300;










if (!variable_instance_exists(id, "zone_key"))     zone_key = "";    
if (!variable_instance_exists(id, "debug_draw"))   debug_draw = true; 

was_inside = false;


if (zone_key == "") {
    zone_key = room_get_name(room) + ":" + string(id);
}


if (sprite_index == -1) {

}
