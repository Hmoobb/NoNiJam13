draw_self();
//Debug
//draw_text(x, y - 20, "(" + string(gridX) + "," + string(gridY) + ")");




/*
#region
var _mLeft   = sprite_get_bbox_left(global.maskCollisionPlayer);
var _mTop    = sprite_get_bbox_top(global.maskCollisionPlayer);
var _mRight  = sprite_get_bbox_right(global.maskCollisionPlayer);
var _mBottom = sprite_get_bbox_bottom(global.maskCollisionPlayer);

var _xoff = sprite_get_xoffset(global.maskCollisionPlayer);
var _yoff = sprite_get_yoffset(global.maskCollisionPlayer);

//Bbox real da mask, em coordenadas de mundo
var _left   = x - _xoff + _mLeft;
var _top    = y - _yoff + _mTop;
var _right  = x - _xoff + _mRight;
var _bottom = y - _yoff + _mBottom;

var _centerX = (_left + _right)  * 0.5;
var _centerY = (_top  + _bottom) * 0.5;

draw_set_color(c_lime);
draw_set_alpha(0.3);
draw_rectangle(_left, _top, _right, _bottom, false);
draw_set_alpha(1);
draw_rectangle(_left, _top, _right, _bottom, true);

draw_set_color(c_aqua);
draw_circle(_centerX, _centerY, 3, false);
draw_set_color(c_white);

#endregion
*/