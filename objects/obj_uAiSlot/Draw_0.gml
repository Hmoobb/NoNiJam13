//Slot
draw_set_alpha(0);

var _x1 = x -uAiSize /2;
var _y1 = y -uAiSize /2;
var _x2 = x +uAiSize /2;
var _y2 = y +uAiSize /2;
draw_rectangle(_x1, _y1, _x2, _y2, false);

draw_set_alpha(1);

draw_sprite(spr_slotIcon00, 0, _x1 +20, _y1 +20);

//Numeração
draw_set_font(fnt_pixelArial);

var _x = x -4;
var _y = y -uAiSize/2 +10;
var _txt = string(slotIndex +1);
//Outline
var _scale = 0.1;
var _sep = 1;

//4 Direção
draw_set_colour(c_black);
draw_text_transformed(_x -_sep, _y,        _txt, _scale, _scale, 0); //Esquerda
draw_text_transformed(_x +_sep, _y,        _txt, _scale, _scale, 0); //Direita
draw_text_transformed(_x,        _y -_sep, _txt, _scale, _scale, 0); //Cima
draw_text_transformed(_x,        _y +_sep, _txt, _scale, _scale, 0); //Baixo
draw_set_colour(c_white);

//Numero
draw_text_transformed(_x, _y, _txt, .1, .1, 0);

draw_set_font(-1);

//desenha o ícone dentro do slot
if (occupiedId != "waiting")
{
    action_draw_icon(occupiedId, x, y);
}