
var dt = delta_time * 0.000001;


var p = instance_nearest(x, y, obj_player);
if (p == noone) exit;

switch (state) {

    case "idle": {
      
        if (point_distance(x, y, p.x, p.y) < 150 ) {
            state = "orbit";
			
			audio_play_sound(sucking, 1, false); // priority=1, loop=false
            orbit_timer = 0;
        }
    } break;

    case "orbit": {
        orbit_timer += dt;
       
        var ang = orbit_timer * orbit_speed * 360; 
        x = p.x + lengthdir_x(orbit_radius, ang);
        y = p.y + lengthdir_y(orbit_radius, ang);

        if (orbit_timer >= orbit_time) {
            state = "absorbed";
        }
    } break;

    case "absorbed": {
        
        var dir = point_direction(x, y, p.x, p.y);
        var spd = 420;                    
        x += lengthdir_x(spd * dt, dir);
        y += lengthdir_y(spd * dt, dir);


        if (point_distance(x, y, p.x, p.y) <= 8) {

if (!variable_global_exists("collected_spr")) exit;


var n = array_length(global.collected_spr);
if (n <= 0) exit;

var idx = clamp(global.collected_next, 0, n - 1);
var spr_idx = global.collected_spr[idx];


with (obj_player) {
    collected_id  = idx;
    collected_spr = spr_idx;
	    collected_fade  = 0;  
    collected_timer = 0;   
}


global.collected_next = (idx + 1) mod n;



global.spheres_collected += 1;


if (global.spheres_collected >= 7) {
    if (instance_exists(obj_blocker_1)) {
        with (obj_blocker_1) instance_destroy();
    }
}
if (global.spheres_collected >= 7 && !global.event_shown) {
    global.event_shown = true;
    
    var layer_name = "Instances";
    if (!layer_exists(layer_name)) layer_name = layer_get_name(layer); 
    instance_create_layer(0, 0, layer_name, obj_event_overlay);
}


instance_destroy();

        }
    } break;
}
