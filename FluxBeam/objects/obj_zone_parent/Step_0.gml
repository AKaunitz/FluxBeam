
if (!instance_exists(obj_player)) exit;
var p = obj_player;


var has_mask = (sprite_index != -1);
var left, top, right, bottom;

if (has_mask) {
    left   = bbox_left;
    top    = bbox_top;
    right  = bbox_right;
    bottom = bbox_bottom;
} else {
    var half = 200;
    left   = x - half;
    right  = x + half;
    top    = y - half;
    bottom = y + half;
}

var inside = point_in_rectangle(p.x, p.y, left, top, right, bottom);
var entered = (inside && !was_inside);


var gc = instance_find(obj_gameController, 0);
if (gc != noone) {
    if (!variable_instance_exists(gc, "visited_zones") || !ds_exists(gc.visited_zones, ds_type_map)) {
        gc.visited_zones = ds_map_create();
    }

    if (entered) {
        if (!ds_map_exists(gc.visited_zones, zone_key)) {
            ds_map_set(gc.visited_zones, zone_key, true);
            audio_play_sound(messageZ, 0, false); 
        }
    }
}

was_inside = inside;
