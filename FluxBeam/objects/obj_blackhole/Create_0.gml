
state = "idle";               // idle -> emit -> wait_shards -> orbit_player -> absorb_player -> fade
trigger_radius = 340;

p = noone;                   
emit_interval = 0.2;          
emit_timer    = 1;
emit_total    = 7;
emitted       = 0;
shards_in     = 0;

//shard settings
shard_launch_speed = 10;     
shard_launch_jitter = 10;     
shard_orbit_radius  = 200;     
shard_orbit_time    = 3.2;    
shard_orbit_revs    = 1.5;   
shard_absorb_speed  = 80;    

// players settings
player_orbit_radius = 84;
player_orbit_time   = 1.6;
player_orbit_revs   = 2.0;
player_absorb_speed = 120;


fade_t   = 0;
fade_dur = 2.0;



end_spr    = asset_get_index("end");
end_alpha  = 0;
end_fade_in = 0.8; 
end_shown  = false;