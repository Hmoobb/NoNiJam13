///@description Inicia variaveis padrões.
function gfStretchSquashCreate(_scaleX = 1, _scaleY = 1)
{
    //Scalas Iniciais
    scaleX = _scaleX;
    scaleY = _scaleY;
}


///@description Desenha o efeito.
function gfStretchSquashDraw()
{
    draw_sprite_ext(sprite_index, image_index, x, y, scaleX, scaleY, image_angle, image_blend, image_alpha);
}


///@description Aplica o efeito.
function gfStretchSquashExe(_scaleX, _scaleY)
{
    //Força do efeito
    scaleX = _scaleX;
    scaleY = _scaleY;
}


///@description Retorna efeito.
function gfStretchSquashReturn(_ssVel)
{
    //Voltando o tamanho padrão
    scaleX = lerp(scaleX, 1, _ssVel);
    scaleY = lerp(scaleY, 1, _ssVel);
}