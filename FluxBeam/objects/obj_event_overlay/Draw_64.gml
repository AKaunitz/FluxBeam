
if (spr != -1 && alpha > 0) {
    var gw = display_get_gui_width();
    var gh = display_get_gui_height();
    var sw = sprite_get_width(spr);
    var sh = sprite_get_height(spr);

    var maxW = gw * 0.65;
    var scale = min(1, maxW / max(1, sw));

    var cx = gw * 0.5;
    var cy = gh * 0.5;  

    draw_sprite_ext(spr, 0, cx, cy + 100, scale, scale, 0, c_white, alpha);
}
