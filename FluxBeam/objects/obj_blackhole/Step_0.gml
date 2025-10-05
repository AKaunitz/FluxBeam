/// obj_blackhole : Step
var dt = delta_time * 0.000001;


if (p == noone || !instance_exists(p)) {
    p = instance_nearest(x, y, obj_player);
    if (p == noone) exit;
}

switch (state) {

    case "idle": {
        
        if (point_distance(x, y, p.x, p.y) <= trigger_radius) {
            with (p) {
                bh_cine = true;     
                visible = true;   
            }
            emitted   = 0;
            shards_in = 0;
            emit_timer = 0;
            state = "emit";
        }
    } break;

case "emit": {
	audio_play_sound(sucking2, 1, false); 
    emit_timer += dt;

    if (emitted < emit_total && emit_timer >= emit_interval) {
        emit_timer -= emit_interval;

        
        var a0 = point_direction(x, y, p.x, p.y) + random_range(-12, 12);

        var s = instance_create_layer(p.x, p.y, layer_get_name(layer), obj_shard);
        s.bh_id   = id;

        
        s.launch_time  = 0.25;    
        s.orbit_time   = shard_orbit_time; 
        s.absorb_time  = 0.30;    

       
        s.ring_radius  = shard_orbit_radius; 
        s.ring_ang0    = a0;                

        
        s.ring_x = x + lengthdir_x(s.ring_radius, s.ring_ang0);
        s.ring_y = y + lengthdir_y(s.ring_radius, s.ring_ang0);
        s.omega  = (shard_orbit_revs / s.orbit_time) * 360;

       
        s.src_x = p.x;
        s.src_y = p.y;

        emitted += 1;
    }

    if (emitted >= emit_total) {
        state = "wait_shards";
    }
} break;


case "wait_shards": {
    if (shards_in >= emit_total || instance_number(obj_shard) == 0) {
        player_orbit_t = 0;
        player_absorb_t = 0;

        player_ang0  = point_direction(x, y, p.x, p.y);
        player_omega = (player_orbit_revs / player_orbit_time) * 360;

        
        state = "orbit_player";
    }
} break;

case "orbit_player": {
	
    player_orbit_t += dt;
    var ang = player_ang0 + player_omega * player_orbit_t;

    with (p) {
        x = other.x + lengthdir_x(other.player_orbit_radius, ang);
        y = other.y + lengthdir_y(other.player_orbit_radius, ang);
    }

    if (player_orbit_t >= player_orbit_time) {
        
        player_src_x = p.x;
        player_src_y = p.y;
        player_absorb_t = 0;
        state = "absorb_player";
		audio_play_sound(sucking2, 1, false); 
    }
} break;

case "absorb_player": {
	
    player_absorb_t += dt;
    var u = clamp(player_absorb_t / 0.5, 0, 1); 
    
    u = u*u;
	
    with (p) {
        x = lerp(other.player_src_x, other.x, u);
        y = lerp(other.player_src_y, other.y, u);
    }

    if (player_absorb_t >= 0.5) {
        with (p) { visible = false; }
        fade_t = 0;
        state  = "fade";
    }
} break;

    case "fade": {
        fade_t += dt;
        if (fade_t >= fade_dur) {
            room_goto(r_end);
        }
    } break;
}
