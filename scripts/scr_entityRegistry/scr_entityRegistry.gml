global.entities = [];
///@description Adiciona uma entidade na lista, evitando duplicatas
function entity_register(_id)
{
    if (array_get_index(global.entities, _id) == -1)
    {
        array_push(global.entities, _id);
    }
}

///@description Remove uma entidade da lista TODO usar no destoy event.
function entity_unregister(_id)
{
    var _index = array_get_index(global.entities, _id);
    if (_index != -1) array_delete(global.entities, _index, 1);
}

//-------------//

///@description Copia uma sequência de ações, bloqueando qualquer ação fora da lista permitida
function entity_set_actions(_inst, _action_array, _allowed_list)
{
    var _count = min(array_length(_inst.actions), array_length(_action_array));
    for (var _i = 0; _i < _count; _i++)
    {
        var _action = _action_array[_i];
        
        if (array_get_index(_allowed_list, _action) == -1)
        {
            _action = "waiting"; //ação não permitida vira "esperar"
        }
        
        _inst.actions[_i] = _action;
    }
}

///@description Posiciona a entidade no pixel correspondente à célula atual dela.
function entity_place_on_grid(_inst)
{
    var _pos = grid_to_room(_inst.gridX, _inst.gridY);
    _inst.x = _pos[0];
    _inst.y = _pos[1];
}