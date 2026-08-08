///@description Desenha efeito no objeto todo.

///@param {Asset.GMObject} _objVFXDepth  Objeto que vai receber efeito de profundidade.
///@param {Bool}           _draft        Ativa ou desativa o efeito de rascunho do objeto.
///@param {Asset.GMObject} _objVFXDraft  Objeto que vai receber efeito de rascunho.

function gfStencilOver(_objVFXDepth, _draft, _objVFXDraft = self)
{
    //---------------OVER---------------//
    draw_self();
    
    //ativa o stencil
    gpu_set_stencil_enable(true);
    //Define o valor desativado (inicial)
    draw_clear_stencil(0);
    //Define valor ativo
    gpu_set_stencil_ref(1);
    //Define o valor de toda a area com o valor definido na area definida
    gpu_set_stencil_func(cmpfunc_always);
    //Atribui o valor 
    gpu_set_stencil_pass(stencilop_replace);
    //Tira todas as cores
    gpu_set_colourwriteenable(false, false, false, false);
    //Controlando a media de alpha necessaria para desenhar
    gpu_set_alphatestenable(true);
    gpu_set_alphatestref(127); //Media da metade de 256
    
    if (_draft == true)
    { 
        with (_objVFXDraft)
        {
            draw_self();
        }
    }
    else
    {
        
    }
    
    //Bota as cor de novo
    gpu_set_colourwriteenable(true, true, true, true);
    //Tira o alpha test pra deixar coisado denovo
    gpu_set_alphatestenable(false);
    //Desenhanndo apenas na area definida
    gpu_set_stencil_func(cmpfunc_equal);
    
    #region GRADIANTE (SPRITE)
    
    //Intensidade do alpha do efeito
    draw_set_alpha(.3);
    
    //Desenha normalmente o sprite definido. Porem completando toda a tela
    draw_sprite_tiled(spr_stencil00, 0, 0, current_time/10);
    
    //Resetando o alpha do efeito
    draw_set_alpha(1);
    #endregion
    
    //Desabilita o stencil
    gpu_set_stencil_enable(false);
    
    
    gfStencilOverLap(_objVFXDepth);
}

///@description Desenha efeito no objeto todo. E aplica efeito de depth no objeto definido.

///@param {Asset.GMObject} _objVFXDepth Objeto que vai receber efeito de profundidade.
///@param {Asset.GMObject} _objVFXDraft Objeto que vai receber efeito de rascunho.

function gfStencilOverLap(_objVFXDepth, _objVFXDraft = self)
{
    //---------------OVERLAP---------------//
    
    //ativa o stencil
    gpu_set_stencil_enable(true);
    //Define o valor desativado (inicial)
    draw_clear_stencil(2);
    //Define valor ativo
    gpu_set_stencil_ref(3);
    //Define o valor de toda a area com o valor definido na area definida
    gpu_set_stencil_func(cmpfunc_always);
    //Atribui o valor 
    gpu_set_stencil_pass(stencilop_replace);
    //Tira todas as cores
    gpu_set_colourwriteenable(false, false, false, false);
    //Controlando a media de alpha necessaria para desenhar
    gpu_set_alphatestenable(true);
    gpu_set_alphatestref(127); //Media de metade de 256
    
    
    with (_objVFXDraft)
    {
        //Condição pra desenhar só quando o obj_definido tiver atrás
        if (depth < _objVFXDepth.depth)
        {
            draw_self();
        }
    }
    
    
    //Bota as cor de novo
    gpu_set_colourwriteenable(true, true, true, true);
    //Tira o alpha test pra deixar coisado denovo
    gpu_set_alphatestenable(false);
    //Desenhanndo apenas na area definida
    gpu_set_stencil_func(cmpfunc_equal);
    
    with (_objVFXDepth)
    {
        gpu_set_fog(true, c_aqua, 0,0);
        
        draw_self();
        
        gpu_set_fog(false, c_aqua, 0,0);
    }
    
    //Desabilita o stencil
    gpu_set_stencil_enable(false);
    depth = -y;
}