
var dt = delta_time * 0.000001;
life -= dt;
image_alpha = max(0, life); 
if (life <= 0) instance_destroy();
depth = 2000;