if (sprite != -1)
{
    draw_sprite_stretched(sprite, 0, 0, 0, room_width, room_height);
}
if (message != "")
{
    draw_set_font(fnt_pixelArial);
    draw_set_halign(1);
    
    var _x = room_width /2;
    var _y = room_height /2;
    
    draw_text_transformed(_x, _y, message, .1, .1, 0);
    
    draw_set_halign(-1);
    draw_set_font(-1);
}