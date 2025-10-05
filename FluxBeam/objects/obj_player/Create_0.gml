

collected_id  = -1;
collected_spr = -1;

collected_fade     = 0;   
collected_fade_dur = 2.0; 

collected_fade_delay = 2.0; 
collected_timer      = 0; 


control_locked = false;   
pulled_to_bh   = false;   
pull_target_id = noone;    
bh_pull_acc    = 950;    

bh_cine = false;  



vx = 0;
vy = 0;


max_speed   = 280; 
accel       = 520; 
coast_time  = 1.6;  
turn_smooth = 0.18;  

deadzone    = 0.05; 
input_eps   = 0.06;  
stop_speed  = 6;     



zone_overlay_spr   = -1; 
zone_overlay_state = 0;   
zone_overlay_alpha = 0;
zone_overlay_timer = 0;

zone_fade_in  = 0.5;    
zone_hold     = 8.0;      
zone_fade_out = 1;       


zone_trigger_radius_default = 96;


sprite_index = playerino;
image_speed  = 2;            
image_index  = 0;




col_r = 8;


in_x = 0;
in_y = 0;

if (!variable_instance_exists(id, "col_fix_x")) col_fix_x = 0;
if (!variable_instance_exists(id, "col_fix_y")) col_fix_y = 0;


repel_range   = 28;   
repel_step    = 2;   
repel_accel   = 700; 