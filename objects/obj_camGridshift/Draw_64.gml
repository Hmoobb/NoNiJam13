if (global.chainActive && global.chainReactionCount > 0)
{
    var _x = display_get_gui_width() /2;
    var _y = 60;
    var _txt = "X" +string(global.chainReactionCount);
    
    draw_set_halign(1);
    draw_set_font(fnt_pixelArial);
    
    //Outline
    var _scale =.3;
    var _sep   = 3;
    
    //4 Direção
    draw_set_colour(c_black);
    draw_text_transformed(_x -_sep, _y,       _txt, _scale, _scale, 0); //Esquerda
    draw_text_transformed(_x +_sep, _y,       _txt, _scale, _scale, 0); //Direita
    draw_text_transformed(_x,       _y -_sep, _txt, _scale, _scale, 0); //Cima
    draw_text_transformed(_x,       _y +_sep, _txt, _scale, _scale, 0); //Baixo
    draw_set_colour(c_white);
    
    //Texto
    draw_text_transformed(_x, _y, _txt, _scale, _scale, 0);
    
    draw_set_font(-1);
    draw_set_halign(-1);
}