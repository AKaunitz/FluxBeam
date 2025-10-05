if (asset_get_index("obj_overlay") != -1) {
    instance_create_layer(0, 0, "Instances", obj_overlay);
}

if (!did_spawn_bg) {
    if (asset_get_index("obj_back") != -1 && !instance_exists(obj_back)) {
        instance_create_layer(0, 0, instances_layer_name, obj_back);
		
    }
    did_spawn_bg = true
	

}


if (!did_spawn_player) {
    if (asset_get_index("obj_player") != -1) {
        if (!instance_exists(obj_player)) {
            var px = room_width  * 0.2;
            var py = room_height * 0.2;
            follow_target = instance_create_layer(px, py, instances_layer_name, obj_player);
        } else {
            follow_target = instance_nearest(room_width*0.2, room_height*2, obj_player);
        }
    }
    did_spawn_player = true;
}



if (!variable_global_exists("spheres_collected")) global.spheres_collected = 0;
global.event_shown = false;


global.spr_xEvent = special;   
