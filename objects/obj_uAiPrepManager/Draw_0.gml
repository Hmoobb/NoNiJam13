if (selectedAction != "")
{
    action_draw_icon(selectedAction, mouse_x, mouse_y, 0.7);
    
    //Texto da ação quando selecionada
    var _data = action_get_data(selectedAction);
    
    var _x   = mouse_x -16;
    var _y   = mouse_y +20;
    var _txt = _data.name;
    
    draw_set_font(fnt_pixelArial);
    //Outline
    var _scale = .1;
    var _sep   = 1;
    //4 Direção
    draw_set_colour(c_black);
    draw_text_transformed(_x -_sep, _y,        _txt, _scale, _scale, 0); //Esquerda
    draw_text_transformed(_x +_sep, _y,        _txt, _scale, _scale, 0); //Direita
    draw_text_transformed(_x,        _y -_sep, _txt, _scale, _scale, 0); //Cima
    draw_text_transformed(_x,        _y +_sep, _txt, _scale, _scale, 0); //Baixo
    draw_set_colour(c_white);
    
    //Texto
    draw_text_transformed(_x, _y, _txt, _scale, _scale, 0);
    
    draw_set_font(-1);
    gamefeel_on_action_held(selectedAction, mouse_x, mouse_y); //GAMEFEEL TODO
}