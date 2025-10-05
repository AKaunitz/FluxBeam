
var gw = display_get_gui_width();
var gh = display_get_gui_height();


if (state == "fade" || state == "end") {
    var a = (state == "end") ? 1 : clamp(fade_t / fade_dur, 0, 1);
    draw_set_alpha(a);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);
    draw_set_alpha(1);
}

