
var dt = delta_time * 0.000001;
if (bh_id == noone || !instance_exists(bh_id)) { instance_destroy(); exit; }


if (!variable_instance_exists(id, "phase")) { phase = 0; t = 0; } // 0=launch,1=orbit,2=absorb


function ease_out_quad(u) { u = clamp(u,0,1); return 1 - (1-u)*(1-u); }
function ease_in_quad(u)  { u = clamp(u,0,1); return u*u; }

switch (phase) {
    
    case 0: {
        t += dt;
        var u = ease_out_quad(t / max(launch_time, 0.001));
        x = lerp(src_x, ring_x, u);
        y = lerp(src_y, ring_y, u);

        if (t >= launch_time) {
           
            ring_ang0 = point_direction(bh_id.x, bh_id.y, x, y);
            t = 0;
            phase = 1;
        }
    } break;

    
    case 1: {
        t += dt;
        var ang = ring_ang0 + omega * t;
        x = bh_id.x + lengthdir_x(ring_radius, ang);
        y = bh_id.y + lengthdir_y(ring_radius, ang);

        if (t >= orbit_time) {
            
            src_x = x; src_y = y;
            t = 0;
            phase = 2;
        }
    } break;

   
    case 2: {
        t += dt;
        var u = ease_in_quad(t / max(absorb_time, 0.001));
        x = lerp(src_x, bh_id.x, u);
        y = lerp(src_y, bh_id.y, u);

        if (t >= absorb_time) {
            with (bh_id) shards_in += 1;
            instance_destroy();
        }
    } break;
}
