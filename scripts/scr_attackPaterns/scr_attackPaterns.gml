///@description Retorna lista de células afetadas por um padrão de ataque, baseado no facing.
function attack_get_pattern_cells(_e, _pattern)
{
    var _cells = [];
    var _dir = facing_get_delta(_e.facing);
    
    //células à frente
    for (var _i = 1; _i <= _pattern.forward; _i++) 
    {
        var _cx = _e.gridX +_dir.dx *_i;
        var _cy = _e.gridY +_dir.dy *_i;
        if (!grid_is_valid(_cx, _cy)) break;
        
        array_push(_cells, [_cx, _cy]);
        
        if (_pattern.stopAtFirstHit)
        {
            var _occ = grid_get(_cx, _cy);
            if (_occ != noone && instance_exists(_occ)) break;
        }
    }
    
    //células atrás
    for (var _i = 1; _i <= _pattern.backward; _i++)
    {
        var _cx = _e.gridX -_dir.dx *_i;
        var _cy = _e.gridY -_dir.dy *_i;
        if (!grid_is_valid(_cx, _cy)) break;
        array_push(_cells,[_cx, _cy]);
    }
    
    //raio ao redor
    if (_pattern.radius > 0)
    {
        var _area = grid_get_area(_e.gridX, _e.gridY, _pattern.radius);
        for (var _i = 0; _i < array_length(_area); _i++)
        {
            array_push(_cells, _area[_i]);
        }
    }
    return _cells;
}

///@description Ataque acha células, mata quem tiver lá, aciona gamefeel.
function attack_execute_pattern(_e, _pattern, _effectId)
{
    var _cells = attack_get_pattern_cells(_e, _pattern);
    
    for (var _i = 0; _i < array_length(_cells); _i++)
    {
        var _cx = _cells[_i][0];
        var _cy = _cells[_i][1];
        
        gamefeel_on_attack_cell(_e, _cx, _cy, _effectId); //1 por célula atingida TODO
        
        var _occupant  = grid_get(_cx, _cy);
        if (_occupant != noone && instance_exists(_occupant) && _occupant != _e)
        {
            if (_occupant.entityType != _e.entityType) 
            {
                entity_trigger_death(_occupant);
            }
        }
    }
    
    //rastro
    if (array_length(_cells) > 0)
    {
        var _last   = _cells[array_length(_cells) -1];
        var _origin = grid_to_room(_e.gridX, _e.gridY);
        var _target = grid_to_room(_last[0], _last[1]);
        
        gamefeel_on_attack_line(_origin[0], _origin[1], _target[0], _target[1], _effectId); //1 por ataque
    }
}