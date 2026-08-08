//Definindo diametro/circunferencia
var _larg = pi /qtd;

//Desenha o texto
for (var _i = 0; _i < qtd; _i++)
{
    //Direção
    var _dir  = (_i -pos) *_larg;
    //Tamanho
    var _size = 500;
    //Espaço entre letras
    var _spc  = 200;
    //Cor da letra
    var _col  = c_white;
    //Tamanho do sprite
    var _w = sprW3;
    var _h = sprH3;
    
    //Texto1
    //Tamanho do texto
    var _txtW = txtW1;
    var _txtH = txtH1;
    
    //Posição dos botões
    var _x = room_width/2+_spc -lengthdir_x(_size, _dir);
    var _y = room_height/2 +(_i -pos) *_spc;
    
    //Selecionado
    if (_i == ind)
    {
        //Cor da seleção
        _col = c_white;
        
        //Muda o tamanho do sprite
        _w = sprW2*2;
        _h = sprH2*2;
        
        //Muda tamanho do texto
        _txtW = txtH2*3;
        _txtH = txtH2*3;
    }
    
    //Desenhando o sprite
    draw_sprite_stretched(spr, 0, _x -_w/2, _y -_h/2, _w, _h);
    
    //Seters
    draw_set_font(fnt_font1);
    draw_set_halign(1);
    draw_set_valign(1);
    
    //Texto 1
    draw_set_colour(_col);
    var _sep = _y %_y-_y;
    draw_text_ext_transformed(_x, _y, menu[_i].label, _sep, 10, _txtW, _txtH, txtAngle);
    
    //Reseters
    draw_set_font(-1);
    draw_set_halign(-1);
    draw_set_valign(-1);
    draw_set_colour(-1);
}