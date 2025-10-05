
var gw = display_get_gui_width();
var gh = display_get_gui_height();


var a = 1 - clamp(t / fade_time, 0, 1);
if (a > 0) {
    draw_set_alpha(a);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);
    draw_set_alpha(1);
}


var start_hint = fade_time + wait_after + hint_hold;
if (t >= start_hint && sprite_exists(hint_sprite)) {
    
    var u = clamp((t - start_hint) / hint_fade_out, 0, 1);

   
    var v  = 1 - abs(2*u - 1);
    var ha = v*v*(3 - 2*v); 

    if (ha > 0) {
        var sw = sprite_get_width(hint_sprite);
        var sh = sprite_get_height(hint_sprite);
        var maxW = gw * 0.6;
        var scale = min(1, maxW / max(1, sw));

        var cx = gw * 0.5;
        var cy = gh * 0.82; 

        
        draw_sprite_ext(hint_sprite, 0, 150, 300, scale, scale, 0, c_white, ha);

    }
}


