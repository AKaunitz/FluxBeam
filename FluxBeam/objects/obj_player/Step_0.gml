
depth = -2000;

var dt = delta_time * 0.000001;


if (bh_cine) {
    vx = 0; vy = 0;
    depth = -y;     
    exit;         
}



var last = image_number - 1;


if (image_index >= last) {
    image_index = last;               
    image_speed = -abs(image_speed);   
}


if (image_index <= 0) {
    image_index = 0;
    image_speed =  abs(image_speed);
}




var ix = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var iy = keyboard_check(ord("S")) - keyboard_check(ord("W"));



if (control_locked) {
    ix = 0; iy = 0;
}


var ilen = sqrt(ix*ix + iy*iy);
if (ilen > 1) { ix /= ilen; iy /= ilen; }


in_x = lerp(in_x, ix, turn_smooth);
in_y = lerp(in_y, iy, turn_smooth);


var smag = sqrt(in_x*in_x + in_y*in_y);
if (smag < input_eps) { in_x = 0; in_y = 0; smag = 0; }
else if (smag > 1) { in_x /= smag; in_y /= smag; }


vx += in_x * accel * dt;
vy += in_y * accel * dt;


var damp = power(0.05, dt / max(coast_time, 0.001));
vx *= damp; vy *= damp;


var vlen = sqrt(vx*vx + vy*vy);
if (vlen < stop_speed) { vx = 0; vy = 0; vlen = 0; }


if (vlen > max_speed) {
    var k = max_speed / vlen;
    vx *= k; vy *= k;
}

// --- REPEL FROM WALLS
{
    var OBJr = asset_get_index("obj_blocker");
    if (OBJr != -1) {
      
        var repel_range = 28;  
        var repel_step  = 2;  
        var repel_accel = 700;

       
        var rrp = 8;
        if (variable_instance_exists(id, "col_r")) rrp = col_r;

        var pushx = 0, pushy = 0, d, hit;

        
        hit = false;
        for (d = 0; d <= repel_range; d += repel_step) {
            if (collision_circle(x + d, y, rrp, OBJr, true, true)) { hit = true; break; }
        }
        if (hit) pushx -= (repel_range - d) / repel_range;

       
        hit = false;
        for (d = 0; d <= repel_range; d += repel_step) {
            if (collision_circle(x - d, y, rrp, OBJr, true, true)) { hit = true; break; }
        }
        if (hit) pushx += (repel_range - d) / repel_range;

      
        hit = false;
        for (d = 0; d <= repel_range; d += repel_step) {
            if (collision_circle(x, y + d, rrp, OBJr, true, true)) { hit = true; break; }
        }
        if (hit) pushy -= (repel_range - d) / repel_range;

       
        hit = false;
        for (d = 0; d <= repel_range; d += repel_step) {
            if (collision_circle(x, y - d, rrp, OBJr, true, true)) { hit = true; break; }
        }
        if (hit) pushy += (repel_range - d) / repel_range;

       
        var plen = sqrt(pushx*pushx + pushy*pushy);
        if (plen > 0) {
            pushx /= plen; pushy /= plen;
            vx += pushx * repel_accel * dt;
            vy += pushy * repel_accel * dt;

           
            var v2 = sqrt(vx*vx + vy*vy);
            if (v2 > max_speed) {
                var k2 = max_speed / v2;
                vx *= k2; vy *= k2;
            }
        }
    }
}



if (pulled_to_bh && pull_target_id != noone) {
    var dir = point_direction(x, y, pull_target_id.x, pull_target_id.y);
    vx += lengthdir_x(bh_pull_acc * dt, dir);
    vy += lengthdir_y(bh_pull_acc * dt, dir);
}


var dx = vx * dt;
var dy = vy * dt;


var rr = 8;
if (variable_instance_exists(id, "col_r")) rr = col_r;


var BLOCKER = asset_get_index("obj_blocker");


var steps = max(1, ceil(max(abs(dx), abs(dy))));
var sx = dx / steps;
var sy = dy / steps;

repeat (steps) {
    // X
    var nx = x + sx;
    var hitX = false;
    if (BLOCKER != -1) {
        hitX = collision_circle(nx, y, rr, BLOCKER, true, true);
    }
    if (!hitX) {
        x = nx;
    } else {
        vx = 0;
        sx = 0;
    }

    // Y
    var ny = y + sy;
    var hitY = false;
    if (BLOCKER != -1) {
        hitY = collision_circle(x, ny, rr, BLOCKER, true, true);
    }
    if (!hitY) {
        y = ny;
    } else {
        vy = 0;
        sy = 0; 
    }
}


if (keyboard_check(vk_space)) {
    var brake = power(0.05, dt / 0.20);
    vx *= brake; vy *= brake;
}



if (collected_spr != -1) {
    collected_timer += dt;

   
    if (collected_timer >= collected_fade_delay) {
        collected_fade = min(collected_fade + dt, collected_fade_dur);

        if (collected_fade >= collected_fade_dur) {
            
            collected_spr   = -1;
            collected_id    = -1;
            collected_fade  = 0;
            collected_timer = 0;
        }
    }
}




{
    var z = instance_nearest(x, y, obj_zone_parent);
    if (z != noone) {
       
        var has_fired  = variable_instance_exists(z, "fired") ? z.fired : false;
        var spr        = variable_instance_exists(z, "msg_sprite") ? z.msg_sprite : -1;
        var zrad       = variable_instance_exists(z, "trigger_radius") ? z.trigger_radius : zone_trigger_radius_default;

        if (!has_fired && spr != -1 && point_distance(x, y, z.x, z.y) <= zrad) {
           
            with (z) fired = true;

            
            zone_overlay_spr   = spr;
            zone_overlay_state = 1;      // fade-in
            zone_overlay_timer = 0;
            zone_overlay_alpha = 0;
        }
    }
}


if (zone_overlay_state != 0) {
    
    function sstep(u) { u = clamp(u,0,1); return u*u*(3 - 2*u); }

    switch (zone_overlay_state) {
        case 1:
            zone_overlay_timer += dt;
            var u1 = clamp(zone_overlay_timer / max(zone_fade_in, 0.001), 0, 1);
            zone_overlay_alpha = sstep(u1);
            if (zone_overlay_timer >= zone_fade_in) {
                zone_overlay_state = 2;
                zone_overlay_timer = 0;
                zone_overlay_alpha = 1;
            }
        break;

        case 2: 
            zone_overlay_timer += dt;
            zone_overlay_alpha = 1;
            if (zone_overlay_timer >= zone_hold) {
                zone_overlay_state = 3;
                zone_overlay_timer = 0;
            }
        break;

        case 3:
            zone_overlay_timer += dt;
            var u3 = clamp(zone_overlay_timer / max(zone_fade_out, 0.001), 0, 1);
            zone_overlay_alpha = 1 - sstep(u3);
            if (zone_overlay_timer >= zone_fade_out) {
                zone_overlay_state = 0;
                zone_overlay_alpha = 0;
                zone_overlay_timer = 0;
                zone_overlay_spr   = -1;
            }
        break;
    }
}


