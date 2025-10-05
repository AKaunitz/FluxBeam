
persistent = true;


base_w = 1280;
base_h = 720;

if (!audio_is_playing(mainTheme)) {
    audio_play_sound(mainTheme, 0, true); // priority=0, loop=true
}



did_spawn_bg     = false;
did_spawn_player = false;



global.spheres_collected = 0;   


visited_zones = ds_map_create(); 




global.collected_spr = array_create(7, -1);


global.collected_spr[0] = x0collected;
global.collected_spr[1] = x1collected;
global.collected_spr[2] = x2collected;
global.collected_spr[3] = x3collected;
global.collected_spr[4] = x4collected;
global.collected_spr[5] = x5collected;
global.collected_spr[6] = x6collected;

global.collected_next = 0; 




window_set_size(base_w, base_h);
surface_resize(application_surface, base_w, base_h);


view_enabled = true;
view_set_visible(0, true);


var w = window_get_width();
var h = window_get_height();

if (is_undefined(view_camera[0]) || view_camera[0] == noone) {
    var cam = camera_create_view(0, 0, w, h, 0, -1, -1, 0, 0);
    view_set_camera(0, cam);
} else {
    camera_set_view_size(view_camera[0], w, h);
    camera_set_view_pos(view_camera[0], 0, 0);
}


view_set_wport(0, w);
view_set_hport(0, h);
view_set_xport(0, 0);
view_set_yport(0, 0);


display_set_gui_size(w, h);


follow_target = noone;
cam_smooth    = 0.12;


instances_layer_name = "Instances";
if (layer_exists(instances_layer_name) == false) {
    layer_create(0, instances_layer_name);
}




cam_off_x = 70;
cam_off_y = 70;






fx_layer_name   = "FX";
if (!layer_exists(fx_layer_name)) layer_create(10, fx_layer_name);

particle_interval = 0.5;   
particle_timer    = 0;
particle_cap      = 7;    
special_condition = false;
spawn_margin      = 48;  
despawn_margin    = 96;  
