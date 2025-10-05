if (collected_spr != -1) {
   var ha = 1 - clamp(collected_fade / collected_fade_dur, 0, 1);

    draw_sprite_ext(collected_spr, 0, 32, 32, 1, 1, 0, c_white, ha);
}





if (zone_overlay_spr != -1 && zone_overlay_alpha > 0) {
    var gw = display_get_gui_width();
    var gh = display_get_gui_height();

    var sw = sprite_get_width(zone_overlay_spr);
    var sh = sprite_get_height(zone_overlay_spr);

    var maxW  = gw * 0.65;                      
    var scale = min(1, maxW / max(1, sw));

    var cx = gw * 0.5;
    var cy = gh * 0.82;                        

    draw_sprite_ext(zone_overlay_spr, 0, cx, cy, scale, scale, 0, c_white, zone_overlay_alpha);
	
		
	
}
