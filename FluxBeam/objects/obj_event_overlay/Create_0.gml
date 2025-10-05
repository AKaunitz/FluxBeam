
spr = (variable_global_exists("spr_xEvent") ? global.spr_xEvent : -1);

state = 1;           // 1=fade-in, 2=hold, 3=fade-out
t = 0;

fade_in  = 0.35;    
hold     = 5.0;     
fade_out = 0.6;     

alpha = 0;


if (spr == -1) instance_destroy();
