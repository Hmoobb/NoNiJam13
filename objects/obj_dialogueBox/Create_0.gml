//#macro __guiW display_get_gui_width()
//#macro __guiH display_get_gui_height()

//Quantidade de letras para o efeito de digitação
txtIndex =  1;

//Altera pagina/texto
page = 0;

//Finaliza o dialogo
dialogueEnd = function()
{
    with (player)
    {
        state = stateIdle;
    }
    instance_destroy();
}

///@description Desenha o dialogo na tela
///@param {_text} _text Define a estrutura de dados que vai ser usado.
drawDialogue = function(_dialogueInfos)
{
    //Dimensões do sprite
    static __sprW = sprite_get_width (spr_dialogueBox);
    static __sprH = sprite_get_height(spr_dialogueBox);
    //Dimensões da tela
    static __guiW = display_get_gui_width ();
    static __guiH = display_get_gui_height();
    
    //Converte as dimensões de pixel para porcentagem
    var _scaleX    = (__guiW  *1) /__sprW;
    var _scaleY    = (__guiH *.2) /__sprH;
    
    //Texto que vai ser desenhado
    var _txt       = _dialogueInfos.text[page];
    //Velocidade de digitação
    var _txtVel    = _dialogueInfos.txtVel;
    //Retrado a ser desenhado
    var _portrait  = _dialogueInfos.portrait[page];
    //Quantidade de pagina
    var _qtPage    = array_length(_dialogueInfos.text) -1;
    
    //Dimensões do retrado
    var _portraitS = (__guiH *.2) / sprite_get_height(_portrait);
    
    //Pega o texto
    var _txtCopy   = string_copy(_txt, 1, txtIndex);
    //Pega o tamanho do texto completo
    var _txtSize   = string_length(_txt);
    //Margem
    var _margin    = string_height("I");
    //Posição do y da caixa
    var _yy        = __guiH - (_scaleY *__sprH) -10;
    
    //Muda o texto/pagina
    if (keyboard_check_released(vk_enter))
    {
        if (txtIndex < _txtSize) 
        {
            txtIndex = _txtSize;
        }
        else if (page < _qtPage)
        {
        	txtIndex = 0;
            page ++;
        }
        else
        {
            dialogueEnd();
        }
    }
    //Efeito de digitação
    if (txtIndex <= _txtSize) txtIndex += _txtVel;
    
    //Desenha o background
    draw_sprite_ext(spr_dialogueBox,0, 0,_yy, _scaleX,_scaleY, 0, c_white, 1);
    
    //Desenhando o retrado
    draw_sprite_ext(_portrait, 0, _margin, _yy, _portraitS, _portraitS, 0, c_white, 1);
    
    //Desenha o texto
    draw_text_ext(_margin +(__sprW *_scaleX)*.13, _yy +_margin, _txtCopy, _margin, __guiW);
}