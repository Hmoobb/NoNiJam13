var _guiW = display_get_gui_width();
var _guiH = display_get_gui_height();

var _xScale = _guiW / sprite_get_width(sprite_index);
var _yScale = _guiH / sprite_get_height(sprite_index);

draw_sprite_ext(sprite_index, image_index, 0, 0, _xScale, _yScale, 0, image_blend, image_alpha);