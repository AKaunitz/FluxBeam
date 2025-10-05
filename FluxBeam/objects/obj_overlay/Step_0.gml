
var dt = delta_time * 0.000001;
t += dt;

var total = fade_time + wait_after + hint_fade_in + hint_hold + hint_fade_out;
if (t > total) instance_destroy();
