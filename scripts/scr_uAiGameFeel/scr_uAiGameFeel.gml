///@description Chamado quando o bloco encaixa corretamente num slot.
function gamefeel_on_selection_success(_block, _slot)
{
    //TODO ex. bounce ao encaixar, partícula de "confirmação", som de "snap"
    
    gfScreenShake(4);
    
    gfSfxEffect(snd_selectionSuccess, 3.55, .05, .1);
}

///@description Chamado quando o bloco é solto fora de qualquer slot válido.
function gamefeel_on_selection_cancelled(_block)
{
    //TODO ex. shake, som de erro, fade out antes de destruir
    
    gfScreenShake(4);
    gfFlashDamage(c_red, .2)
    
    gfSfxEffect(snd_selectionCancelled, 3.55, .05, .1);
}

///@description Chamado quando o jogador seleciona uma ação na paleta.
function gamefeel_on_action_selected(_actionId)
{
    //TODO som de "clique", leve highlight/pulse no ícone
    gfScreenShake(2);
    
    gfSfxEffect(snd_selected, 3.55, .05, .1);
}

///@description Chamado enquanto uma ação está selecionada.
function gamefeel_on_action_held(_actionId, _x, _y)
{
    //TODO aqui pode ter pulso contínuo, partícula de rastro, brilho, etc
    gfCreateParticle(,,,,,, mouse_x, mouse_y);
}

///@description Chamado quando o jogador limpa um slot manualmente (clique sem seleção).
function gamefeel_on_drop_removed(_slot)
{
    //TODO tween de "sumir" antes do ícone desaparecer do slot
    gfScreenShake(4);
    gfFlashDamage(c_black, .1)
}
//-----------------------------------------//

///@description Chamado 1x por ataque do atirador até a célula mais distante atingida.
function gamefeel_on_attack_line(_x1, _y1, _x2, _y2, _effectId)
{
    fx_spawn_line(_x1, _y1, _x2, _y2, 3, 10, "fade", c_red); //placeholder
    //TODO screenshake, cor diferente conforme _effectId
}

///@description Chamado 1 veizi PARA CADA célula atingida, impactus.
function gamefeel_on_attack_cell(_mover, _gx, _gy, _effectId)
{
    //TODO aqui entra partícula de impacto mar screenshake mar forte
    gfScreenShake(64);
}

///@description Chamado 1 vezis por dash a trilha que recua do ponto de saída até o de chegada.
function gamefeel_on_dash_trail(_x1, _y1, _x2, _y2)
{
    fx_spawn_line(_x1, _y1, _x2, _y2, 3, 15, "recede"); //placeholder
}

//-----------------------------------------//

///@description Chamado ANTES da entidade mudar de célula — o "impulso" do pulo.
function gamefeel_on_move_start(_e, _from_gx, _from_gy, _to_gx, _to_gy)
{
    // _e é a instância — aplica o stretch nela mesma:
    with (_e)
    {
        //TODO stretch na direção do movimento
        //image_xscale = 1.2; image_yscale = 0.8;
    }
    gfScreenShake(2);
}

///@description Chamado DEPOIS da entidade já estar na nova célula — a "aterrissagem".
function gamefeel_on_move_land(_e, _gx, _gy)
{
    with (_e)
    {
        //TODO squash de chegada
        //image_xscale = 0.8; image_yscale = 1.2;
    }
    gfCreateParticle(,,,,,, _e.x, _e.y, obj_particleDust, spr_01particle01, spr_01particle02, ,,,,);
}

///@description Chamado 1x PARA CADA elo da cadeia. _event tem .gx/.gy (posição em GRID, não pixel).
function gamefeel_on_chain_link(_event, _linkIndex)
{
    var _pos = grid_to_room(_event.gx, _event.gy); //converte grid : pixel
    var _px = _pos[0] + global.cellS /2;
    var _py = _pos[1] + global.cellS /2;
    
    // TODO SFX que sobe de pitch conforme _linkIndex aumenta
    gfSfxEffect(snd_chainDeath, 3.60 +(_linkIndex *.05), .1, .1);
    gfCreateParticle(,,20,40,,, _px, _py,,,,,,,,c_red);
    gfScreenShake(32)
}

///@description Chamado 1x quando a cadeia inteira termina (último elo processado).
function gamefeel_on_chain_end(_totalLinks)
{
    //TODO SFX grave de "fim de combo", flash de tela
    gfSfxEffect(snd_chainEnd, 3.30, .1, .1);
    gfFlashDamage(c_white, .3);
    gfScreenShake(64);
}
//-----------------------------------------//

///@description Chamado quando um inimigo morre por colisão/toque TODO arremessar.
function gamefeel_on_enemy_defeated(_enemy, _source)
{
    //TODO partícula de "explode e é jogado na direção que veio"
    
    /*
    var _ex = _enemy.x;
    var _ey = _enemy.y;
    
    //Não sei oque não sei que lá
    with (_enemy)
    {
    }
    */
    
    //Arremessar com base na direção de facing
    gfSfxEffect(snd_chainDeath, 3.60, .1, .1);
    gfScreenShake(16);
    gfFlashDamage(c_green, .4);
}

///@description Chamado sempre que QUALQUER entidade morre, não importa o motivo.
function gamefeel_on_entity_death(_inst, _reason)
{
    //TODO particula
    gfCreateParticle(,,20,40,,, _inst.x, _inst.y,,,,,,,,c_red);
}

///@description Chama quando um item coletado.
function gamefeel_on_item_collected(_item, _collector)
{
    //TODO efeito de coleta, particula, screenshake dependendo.
}

//-----------------------------------------//

//@description Spawna linha do dash.
function fx_spawn_line(_x1, _y1, _x2, _y2, _thickness, _lifetime, _mode = "fade", _color = c_white)
{
    var _fx = instance_create_depth(_x1, _y1, 0, obj_fxLine);
    _fx.x1 = _x1; _fx.y1 = _y1;
    _fx.x2 = _x2; _fx.y2 = _y2;
    _fx.thickness = _thickness;
    _fx.lifeTime  = _lifetime;
    _fx.mode      = _mode;
    _fx.color     = _color;
    return _fx;
}

function entity_perform_move(_e, _gx, _gy)
{
    if (!grid_can_move_to(_e, _gx, _gy)) return false;
    
    gamefeel_on_move_start(_e, _e.gridX, _e.gridY, _gx, _gy); //ANTES de mover
    
    grid_set(_e.gridX, _e.gridY, noone);
    _e.gridX = _gx;
    _e.gridY = _gy;
    grid_set(_gx, _gy, _e.id);
    
    var _pos = grid_to_room(_gx, _gy);
    _e.x = _pos[0];
    _e.y = _pos[1];
    
    gamefeel_on_move_land(_e, _gx, _gy); //DEPOIS de mover
    return true;
}