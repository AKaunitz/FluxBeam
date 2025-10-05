
if (!view_enabled) exit;

var cam = (!is_undefined(view_camera[0])) ? view_camera[0] : noone;
if (cam == noone) exit;


if (!instance_exists(follow_target)) {
    if (instance_exists(o_player)) {
        follow_target = instance_nearest(room_width*0.5, room_height*0.5, o_player);
    } else {

        exit;
    }
}

var vw = camera_get_view_width(cam);
var vh = camera_get_view_height(cam);

var cx = camera_get_view_x(cam);
var cy = camera_get_view_y(cam);


var tx = follow_target.x - vw * 0.5 + cam_off_x;
var ty = follow_target.y - vh * 0.5 + cam_off_y;

cx = lerp(cx, tx, cam_smooth);
cy = lerp(cy, ty, cam_smooth);

camera_set_view_pos(cam, floor(cx), floor(cy));
