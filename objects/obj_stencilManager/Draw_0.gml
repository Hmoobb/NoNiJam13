//---------------OVER---------------//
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


with (obj_treeDonut)
{
    draw_self();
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


with (obj_treeDonut)
{
    //Condição pra desenhar só quando o obj_definido tiver atrás
    if (depth < obj_player.depth)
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


with (obj_player)
{
    gpu_set_fog(true, c_aqua, 0,0);
    
    draw_self();
    
    gpu_set_fog(false, c_aqua, 0,0);
}

//Desabilita o stencil
gpu_set_stencil_enable(false);