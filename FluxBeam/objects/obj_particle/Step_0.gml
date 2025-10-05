
var dt = delta_time * 0.000001;

depth = 1000;
x += vx * dt;
y += vy * dt;


trail_acc += dt;
if (trail_acc >= trail_step) {
    trail_acc -= trail_step;
    var r = instance_create_layer(x, y, fx_layer_name, obj_remnant);
  
}


var cam = view_camera[0];
var cx  = camera_get_view_x(cam);
var cy  = camera_get_view_y(cam);
var cw  = camera_get_view_width(cam);
var ch  = camera_get_view_height(cam);

if (x < cx - despawn_margin || x > cx + cw + despawn_margin
 || y < cy - despawn_margin || y > cy + ch + despawn_margin) {
    instance_destroy();
}
