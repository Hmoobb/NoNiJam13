global.tutorialCatalog =
{
    "0":
    [
        {holdA: 120, duration: 80, repeatt: 8}
    ]
    // "1": [...]
};

///@description Acha a posição do primeiro ícone da paleta, de uma categoria, com estoque >= 1. Retorna noone se não houver nenhum.
function tutorial_find_available_icon_pos(_category)
{
    for (var _i = 0; _i < array_length(global.actionPlayerOrder); _i++)
    {
        var _id   = global.actionPlayerOrder[_i];
        var _data = action_get_data(_id);
        if (_data.category != _category) continue;
        
        if (variable_struct_exists(global.playerActionStock, _id))
        {
            if (global.playerActionStock[$ _id] <= 0) continue;
        }
        
        with (obj_uAiActionIcon)
        {
            if (actionId == _id) return [x, y];
        }
    }
    return noone;
}

///@description Acha a posição do primeiro slot vazio
function tutorial_find_empty_slot_pos()
{
    var _list = obj_uAiPrepManager.slotList;
    for (var _i = 0; _i < array_length(_list); _i++)
    {
        var _slot = _list[_i];
        if (instance_exists(_slot) && _slot.occupiedId == "waiting")
        {
            return [_slot.x, _slot.y];
        }
    }
    return [room_width/2, room_height/2];
}

///@description Cria os steps de tutorial configurados pra wave atual, se houver.
function tutorial_spawn_for_current_wave()
{
    with (obj_tutorialStep)
    {
        if (instance_exists(pointer)) instance_destroy(pointer);
        instance_destroy();
    }
    with (obj_tutorialPointer) { instance_destroy(); }
    
    var _key = string(global.currentLevel);
    if (!variable_struct_exists(global.tutorialCatalog, _key)) return;
    
    var _steps = global.tutorialCatalog[$ _key];
    
    for (var _i = 0; _i < array_length(_steps); _i++)
    {
        var _data = _steps[_i];
        
        var _fromPos = tutorial_find_available_icon_pos("movement");
        if (_fromPos == noone) continue;
        
        var _toPos = tutorial_find_empty_slot_pos();
        
        var _inst = instance_create_depth(0, 0, 0, obj_tutorialStep);
        _inst.fromX = _fromPos[0];
        _inst.fromY = _fromPos[1];
        _inst.toX   = _toPos[0];
        _inst.toY   = _toPos[1];
        
        _inst.holdA        = variable_struct_exists(_data, "holdA")    ? _data.holdA    : 45;
        _inst.moveDuration = variable_struct_exists(_data, "duration") ? _data.duration : 45;
        _inst.repeatMax    = variable_struct_exists(_data, "repeatt")  ? _data.repeatt  : 1;
        
        _inst.pointer = instance_create_depth(_fromPos[0], _fromPos[1], -100000, obj_tutorialPointer);
        _inst.pointer.kind = "click";
    }
}