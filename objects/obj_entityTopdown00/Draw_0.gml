shader_set(sh_hitFlash);
draw_self();
shader_reset();



#region DEBBUGER
draw_text(x,y-sprite_height, stateTxt);
draw_text(x,y-sprite_height-20,  "DestX: "+string(destX));
draw_text(x,y-sprite_height-40,  "DestY: "+string(destY));
draw_text(x,y, "VelH: "+string(velH));
draw_text(x,y+sprite_height-10  , "VelV: "+string(velV));
draw_set_colour(c_red);
draw_text(x,y+sprite_height-20  , "Life: "+string(life));
draw_text(x+80,y+sprite_height-20  , "maxLife: "+string(maxLife));
draw_set_colour(c_white);
draw_set_colour(c_lime)
draw_text(x,y+sprite_height-40  , "stunTimer: "+string(stunTimer));
draw_set_colour(c_white);
draw_text(x-sprite_width,y+sprite_height-50  , "immuneTimer: "+string(immuneTimer));
draw_set_colour(c_aqua);
draw_text(x,y+sprite_height-80  , "givUpTimer: "+string(giveUpTimer));
draw_set_colour(c_white);

var _yOffset   = sprite_get_height(global.maskCollisionEntity)/2;
//Tamanho do circulo pra seguir o player
draw_circle_colour(x, y-_yOffset, circleSize, c_lime, c_lime, 1);
//Tamanho do circulo pra atacar o player
draw_circle_colour(x, y-_yOffset, attackRange, c_red, c_red, 1);
//tamanho do circulo para entrar non estado de freeze
draw_circle_colour(x, y-_yOffset, 8, c_aqua, c_aqua, 1);
//Posição de destino para se mover
draw_line(x,y-_yOffset, destX, destY);

#region MASCARA DE COLISÃO
var _mLeft   = sprite_get_bbox_left(global.maskCollisionEntity);
var _mTop    = sprite_get_bbox_top(global.maskCollisionEntity);
var _mRight  = sprite_get_bbox_right(global.maskCollisionEntity);
var _mBottom = sprite_get_bbox_bottom(global.maskCollisionEntity);

var _xoff = sprite_get_xoffset(global.maskCollisionEntity);
var _yoff = sprite_get_yoffset(global.maskCollisionEntity);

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


#endregion