
var dt = delta_time * 0.000001;
particle_timer += dt;

if (particle_timer >= particle_interval) {
    particle_timer -= particle_interval;

   
    if (special_condition || instance_number(obj_particle) < particle_cap) {
        var cam = view_camera[0];
        var cx  = camera_get_view_x(cam);
        var cy  = camera_get_view_y(cam);
        var cw  = camera_get_view_width(cam);
        var ch  = camera_get_view_height(cam);

       
        var side = irandom(3);
        var sx, sy;

        if (side == 0) {
            sx = cx - spawn_margin;
            sy = random_range(cy - spawn_margin, cy + ch + spawn_margin);
        } else if (side == 1) { 
            sx = cx + cw + spawn_margin;
            sy = random_range(cy - spawn_margin, cy + ch + spawn_margin);
        } else if (side == 2) { 
            sx = random_range(cx - spawn_margin, cx + cw + spawn_margin);
            sy = cy - spawn_margin;
        } else { 
            sx = random_range(cx - spawn_margin, cx + cw + spawn_margin);
            sy = cy + ch + spawn_margin;
        }

        
        var tx = random_range(cx + 0.15*cw, cx + 0.85*cw);
        var ty = random_range(cy + 0.15*ch, cy + 0.85*ch);

        
        var dir   = point_direction(sx, sy, tx, ty) + random_range(-18, 18);
        var speed1 = random_range(140, 240); // px/s

       

var _fx_id = layer_get_id(fx_layer_name);
if (_fx_id == -1) {
    _fx_id = layer_create(10, fx_layer_name);
}
var _fx_name = layer_get_name(_fx_id);


var ParticleObj = asset_get_index("obj_particle");  
if (ParticleObj == -1) ParticleObj = asset_get_index("o_particle"); 


if (ParticleObj != -1) {
    var p = instance_create_layer(sx, sy, _fx_name, ParticleObj);
    if (p != noone) {
        p.vx = lengthdir_x(speed1, dir);
        p.vy = lengthdir_y(speed1, dir);
        p.fx_layer_name  = _fx_name;
        p.despawn_margin = despawn_margin;
    }
}

    }
}
