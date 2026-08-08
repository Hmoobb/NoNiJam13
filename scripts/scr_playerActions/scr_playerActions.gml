///@description Define uma ação em um slot específico do player.
function action_set_slot(_slot_index, _actionId)
{
    if (_slot_index < 0 || _slot_index >= array_length(global.playerActions)) return false;
    if (!variable_struct_exists(global.actionPlayerCatalog, _actionId)) return false;
    
    global.playerActions[_slot_index] = _actionId;
    return true;
}

///@description Limpa um slot, voltando pro "waiting".
function action_clear_slot(_slot_index)
{
    return action_set_slot(_slot_index, "waiting");
}

///@description Reseta toda a sequência do player.
function action_clear_all()
{
    for (var _i = 0; _i < array_length(global.playerActions); _i++)
    {
        if (global.playerActions[_i] != "waiting")
        {
            action_return_stock(global.playerActions[_i]);
        }
        global.playerActions[_i] = "waiting";
    }
}

///@description Retorna o struct de uma ação pelo id.
function action_get_data(_actionId)
{
    if (!variable_struct_exists(global.actionPlayerCatalog, _actionId)) return undefined;
    
    return global.actionPlayerCatalog[$ _actionId];
}