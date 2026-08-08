#region ALTERNANDO ENTRE O MENU
//Controles
var _up    = keyboard_check_released(ord("W"));
var _down  = keyboard_check_released(ord("S"));
//Valor
var _input = _down - _up;

//Mudando de botão
if (_input != 0)
{
    ind += _input;
    
    sprW2 = sprW3;
    sprH2 = sprH3;
    
    //{ } toca som
    gfSfxEffect(snd_starterScreen, 2.3, 1, .1);
}

//Limitando dentro do tamanho do menu
//De baixo volta pra cima
if (ind > qtd -1) ind = 0;
//De cima volta pra baixo
if (ind < 0) ind = qtd -1;

//EFEITOS
var _interval = .5;
var _apply = pos == clamp(pos, ind -_interval, ind +_interval);
//Horizontal
if (_apply)
{
    sprW2 = lerp(sprW2, sprW1 *2, .1);
}
//Vertical
if (sprW2 > sprW1 *2 -50)
{
    sprH2 = lerp(sprH2, sprH1 *2, .1);
}

//Efeito de troca dos botões
pos = lerp(pos, ind, .1);
#endregion


//CLIQUE NO BOTÃO SELECIONADO
if (keyboard_check_released(vk_space))
{
    //{ } tween
    //Muda o sprite
    gfTween(id, "sprW2", sprW2 *1.5, tween_animation.bounce, 20, function(){});
    gfTween(id, "sprH2", sprH2 *1.5, tween_animation.bounce, 20, function(){});
    //O sprite retorna com lerp
    
    //Muda o texto
    gfTween(id, "txtW2", txtW1 *3, tween_animation.bounce, 20, function(){});
    gfTween(id, "txtH2", txtH1 *3, tween_animation.bounce, 20, function()
    {
        //RETORNA TEXTO
        gfTween(id, "txtW2", txtW1, tween_animation.bounce, 15);
        gfTween(id, "txtH2", txtH1, tween_animation.bounce, 15, function()
        {
            //Roda a ação do botão no final da animação
            if (is_method(menu[ind].action))
            {
                menu[ind].action();
            }
        });
    });
}