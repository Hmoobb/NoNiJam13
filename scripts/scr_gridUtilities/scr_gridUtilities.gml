///@description Converte posição da célula para pixel (Superior esquerdo).
function grid_to_room(_gx, _gy)
{
    var _halfCell = obj_gridManager.cellSize /2;
    
    var _px = obj_gridManager.gridOriginX +(_gx *obj_gridManager.cellSize) +_halfCell;
    var _py = obj_gridManager.gridOriginY +(_gy *obj_gridManager.cellSize) +_halfCell;
    return [_px, _py];
}

///@description Converte posição em pixel a célula do grid.
function room_to_grid(_px, _py)
{
    var _gx = floor((_px -obj_gridManager.gridOriginX) /obj_gridManager.cellSize);
    var _gy = floor((_py -obj_gridManager.gridOriginY) /obj_gridManager.cellSize);
    return [_gx, _gy];
}

///@description Confere se a célula existe dentro do grid.
function grid_is_valid(_gx, _gy)
{
    return
    (
        _gx >= 0 and _gx < obj_gridManager.gridW and
        _gy >= 0 and _gy < obj_gridManager.gridH
    );
}

///@description Retorna o ocupante da célula (noone/undefined se não tiver).
function grid_get(_gx, _gy)
{
    //Retorna undefined se não tiver grid
    if (!grid_is_valid(_gx, _gy)) return undefined;
    
    //Retorna grid
    var _index = _gx +(_gy *obj_gridManager.gridW);
    return obj_gridManager.gridData[_index];
}

///@description Define quem ocupa a célula.
function grid_set(_gx, _gy, _value)
{
    //Retorna undefined se  não tiver grid
    if (!grid_is_valid(_gx, _gy)) return false;
    
    //Retornna grid
    var _index = _gx +(_gy *obj_gridManager.gridW);
    obj_gridManager.gridData[_index] = _value;
    return true;
}

//----------------------------------------------------------//

///@description Retorna lista de células [gx,gy] dentro do "tamanho de área" a partir de um centro
function grid_get_area(_gx, _gy, _area_size)
{
    var _cells = [];
    if (_area_size <= 0) return _cells; //0 = sem área
    
    var _ring = _area_size -1; //1 = só o centro, 2 = +1 anel, etc
    
    for (var _dx = -_ring; _dx <= _ring; _dx++)
    {
        for (var _dy = -_ring; _dy <= _ring; _dy++)
        {
            var _cx = _gx +_dx;
            var _cy = _gy +_dy;
            
            if (grid_is_valid(_cx, _cy))
            {
                array_push(_cells, [_cx, _cy]);
            }
        }
    }
    return _cells;
}

///@description Limpa e repopula o grid com a posição atual de todas as entidades
function grid_sync_occupancy()
{
    var _total = obj_gridManager.gridW *obj_gridManager.gridH;
    for (var _i = 0; _i < _total; _i++)
    {
        obj_gridManager.gridData[_i] = noone;
    }
    
    for (var _i = 0; _i < array_length(global.entities); _i++)
    {
        var _e = global.entities[_i];
        if (!instance_exists(_e)) continue;
        grid_set(_e.gridX, _e.gridY, _e.id);
    }
}

///@description Verifica se a entidade pode se mover pra célula (dentro do grid E sem colisão com o mesmo tipo).
function grid_can_move_to(_mover, _gx, _gy)
{
    if (!grid_is_valid(_gx, _gy)) return false;
    
    var _occupant = grid_get(_gx, _gy);
    if (_occupant != noone && instance_exists(_occupant))
    {
        if (_occupant.entityType == _mover.entityType)
        {
            return false; //bloqueado, mesmo tipo já ocupa essa célula
        }
    }
    return true;
}

//----------------------------------------------------------//

///@description Converte a direção de texto
function facing_get_delta(_facing)
{
    switch (_facing)
    {
        case "right":  return {dx:  1,  dy:  0};
        case "left":   return {dx: -1,  dy:  0};
        case "top":    return {dx:  0,  dy: -1};
        case "bottom": return {dx:  0,  dy:  1};
    }
    return {dx: 0, dy: 0};
}

///@description Verifica se a célula está livre pra dash, (bloqueia por qualquer entidade)
function grid_dash_check(_gx, _gy)
{
    if (!grid_is_valid(_gx, _gy)) return false;
    var _occupant = grid_get(_gx, _gy);
    return (_occupant == noone || !instance_exists(_occupant));
}