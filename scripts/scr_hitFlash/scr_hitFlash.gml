///@description Inicia variaveis padrões para o hit flash.
function gfHitFlashCreate()
{
    //Variaveis padrõs
    scaleX = image_xscale;
    
    colour = c_white
    alpha  = 0;
}


///@description Executa o efeito de hit flash.

///@param {Asset.GMColour} _colour Cor do efeito.
///@param {Real}           _alpha  Transparencia inicial quando é executado.

function gfHitFlashExe(_colour = c_white, _alpha = 1)
{
    alpha  = _alpha;
    colour = _colour;
}


///@description Volta o sprite para o valor padrão.

///@param {Real} _returnForce O quão suave vai ser o retorno.
function gfHitFlashReturn(_returnForce = .1)
{
    alpha = lerp(alpha, 0, _returnForce)
}


///@description Desenha o efeito.
function gfHitFlashDraw(_spriteIndex)
{
    if (alpha <= 0.01) return;
    //Desenha o brilho
    shader_set(sh_hitFlash);
    draw_sprite_ext(_spriteIndex, image_index, x, y, scaleX, image_yscale, image_angle, colour, alpha)
    shader_reset();
}