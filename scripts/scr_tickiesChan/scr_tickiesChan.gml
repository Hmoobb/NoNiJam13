///@description Executa um pulso completo, todas as fases, em ordem
function run_tick()
{
    obj_tickManager.tickCount += 1;
    
    for (var _i = 0; _i < array_length(global.entities); _i++)
    {
        var _e = global.entities[_i];
        if (!instance_exists(_e)) continue;
        
        if (_e.tickCooldown > 0) _e.tickCooldown -= 1;
    }
    
    for (var _p = 0; _p < array_length(obj_tickManager.phase); _p++)
    {
        obj_tickManager.phase[_p]();
    }
    advance_all_actions();
}

function phase_movement()
{
    for (var _i = 0; _i < array_length(global.entities); _i++)
    {
        var _e = global.entities[_i];
        
        if (!instance_exists(_e)) continue;
        if (_e.tickCooldown > 0)  continue;
        
        var _actionId = _e.actions[_e.actionIndex];
        var _data     = action_get_data(_actionId);
        
        if (_data.category == "movement") _data.execute(_e);
    }
}

function phase_attack()
{
    for (var _i = 0; _i < array_length(global.entities); _i++)
    {
        var _e = global.entities[_i];
        if (!instance_exists(_e)) continue;
        
        
        var _actionId = _e.actions[_e.actionIndex];
        var _data = action_get_data(_actionId);
        
        if (_data.category == "attack")
        {
            _data.execute(_e);
        }
    }
}

function phase_interaction()
{
    grid_sync_occupancy();
    check_entity_collisions();
    process_reaction_queue();
    
    global.reactionQueue     = global.reactionQueueNext;
    global.reactionQueueNext = [];
    
    //só checa fim de jogo quando NÃO há cadeia em andamento
    if (!global.chainActive)
    {
        check_player_crossing_victory();
        check_invasion_defeat();
        game_check_win_condition();
    }
}

///@description Depois de todas as fases, avança o índice de cada entidade
function advance_all_actions()
{
    for (var i = 0; i < array_length(global.entities); i++)
    {
        var _e = global.entities[i];
        if (!instance_exists(_e)) continue;
        if (_e.tickCooldown > 0) continue; //ainda "esperando", não avança
        
        _e.actionIndex = (_e.actionIndex + 1) mod array_length(_e.actions);
        _e.tickCooldown = irandom_range(_e.tickMin, _e.tickMax) - 1;
    }
}

//------------------------------------------------------//

///@description Confere se todos os inimigos morreram avança o nivel
function game_check_win_condition()
{
    if (global.pendingOutcome != "") return;
    
    for (var _i = 0; _i < array_length(global.entities); _i++)
    {
        var _e = global.entities[_i];
        if (!instance_exists(_e)) continue;
        
        var _typeData = global.entityTypeCatalog[$ _e.entityType];
        
        //ainda tem inimigo vivo
        if (_typeData != undefined && _typeData.hostile) return;
    }
    global.pendingOutcome = "victory";
}

//Vitoria
function game_trigger_victory()
{
    global.qtSlotBonus += global.pendingSlotBonus;
    global.pendingSlotBonus = 0; //zera pra próxima wave
    
    global.currentLevel += 1;
    if (global.currentLevel >= array_length(global.levelCatalog))
    {
        global.currentLevel = 0; //Reinicia contador
        
        global.playerActionStock = variable_clone(global.levelCatalog[global.currentLevel].stock);
        action_clear_all();
        show_announcement(spr_roomComplete00, "Você venceu tudo!! \n Obrigado por jogar!", rm_strategy);
        return;
    }
    //Reset quando muda de nivel
    global.playerActionStock = variable_clone(global.levelCatalog[global.currentLevel].stock);
    action_clear_all();
    show_announcement(spr_roomComplete00, "Onda " + string(global.currentLevel)+ " concluida!", rm_strategy);
}
//Derrota
function game_trigger_defeat()
{
    global.pendingSlotBonus = 0;
    show_announcement(spr_roomComplete00, "Sua área foi invadida! \n Tente novamente!", rm_strategy);
}
