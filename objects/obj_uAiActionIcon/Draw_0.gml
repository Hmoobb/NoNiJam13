action_draw_icon(actionId, x, y);

//Ação da ação
//var _data = action_get_data(actionId);
//draw_text(x - uAiSize/2, y + uAiSize/2 + 4, _data.name);

if (variable_struct_exists(global.playerActionStock, actionId))
{
    var _x   = x -uAiSize /2 -10;
    var _y   = y -uAiSize /2 -10;
    
    draw_set_font(fnt_pixelArial);
    
    //Desenha a quantidade
    var _txt = "x"+ string(global.playerActionStock[$ actionId]);
    
    //Outline
    var _scale =.1;
    var _sep   = 1;
    
    //4 Direção
    draw_set_colour(c_black);
    draw_text_transformed(_x -_sep, _y,       _txt, _scale, _scale, 0); //Esquerda
    draw_text_transformed(_x +_sep, _y,       _txt, _scale, _scale, 0); //Direita
    draw_text_transformed(_x,       _y -_sep, _txt, _scale, _scale, 0); //Cima
    draw_text_transformed(_x,       _y +_sep, _txt, _scale, _scale, 0); //Baixo
    draw_set_colour(c_white);
    
    //Numero
    draw_text_transformed(_x, _y, _txt, _scale, _scale, 0);
    
    
    draw_set_font(-1);
}