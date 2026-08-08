draw_self();

draw_set_halign(1);
draw_set_valign(3);
draw_set_font(fnt_pixelArial);

//Cor da fonte
var _color01 = c_black;
//Centraliza o y
var _y       = y -sprite_height/2;

//Desenhando o texto
draw_text_ext_transformed_colour(x,_y, text, 20, 200, text_scale*fntPct, text_scale*fntPct, image_angle, _color01, _color01, _color01, _color01, image_alpha);


draw_set_halign(-1);
draw_set_valign(-1);
draw_set_font(-1);