
var dt = delta_time * 0.000001;

// smoothstep
function sstep(u){ u = clamp(u,0,1); return u*u*(3-2*u); }

switch (state) {
    case 1: // fade-in
        t += dt;
        alpha = sstep(clamp(t/max(fade_in,0.001),0,1));
        if (t >= fade_in) { state = 2; t = 0; alpha = 1; }
    break;

    case 2: // hold
        t += dt;
        alpha = 1;
        if (t >= hold) { state = 5; t = 0; }
    break;

    case 3: // fade-out
        t += dt;
        alpha = 1 - sstep(clamp(t/max(fade_out,0.001),0,1));
        if (t >= fade_out) instance_destroy();
    break;
}
