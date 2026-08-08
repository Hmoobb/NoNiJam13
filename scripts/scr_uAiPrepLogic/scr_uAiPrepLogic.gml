///@description Tenta encaixar o bloco no slot mais próximo dentro do alcance.
function action_block_try_snap(_block)
{
    var _bestSlot = noone;
    var _bestDist = _block.snapRange;
    
    with (obj_uAiSlot)
    {
        var _d = point_distance(x, y, _block.x, _block.y);
        if (_d <= _bestDist)
        {
            _bestDist = _d;
            _bestSlot = id;
        }
    }
    
    if (_bestSlot != noone)
    {
        //se já tinha um bloco nesse slot, remove ele
        if (_bestSlot.occupantInst != noone && instance_exists(_bestSlot.occupantInst))
        {
            action_return_stock(_bestSlot.occupiedId); //Devolve
            instance_destroy(_bestSlot.occupantInst);  //Destroi
        }
        
        //se esse bloco já estava em outro slot, libera o antigo
        if (_block.currentSlot != noone && instance_exists(_block.currentSlot))
        {
            _block.currentSlot.occupantInst = noone;
            _block.currentSlot.occupiedId   = "waiting";
        }
        
        _block.x = _bestSlot.x;
        _block.y = _bestSlot.y;
        _block.currentSlot = _bestSlot;
        
        _bestSlot.occupantInst = _block.id;
        _bestSlot.occupiedId   = _block.actionId;
        
        action_set_slot(_bestSlot.slotIndex, _block.actionId);
        
        gamefeel_on_drop_success(_block, _bestSlot); //GAMEFEEL TODO
    }
    else
    {
        //soltou fora de qualquer slot válido -> desfaz
        if (_block.currentSlot != noone && instance_exists(_block.currentSlot))
        {
            _block.currentSlot.occupantInst = noone;
            _block.currentSlot.occupiedId   = "waiting";
        }
        action_return_stock(_block.actionId); //Devolve
        gamefeel_on_drop_fail(_block);        //GAMEFEEL TODO
        instance_destroy(_block);
    }
}

///@description Tenta reservar 1 unidade do estoque retorna false se não houver mais.
function action_try_consume_stock(_actionId)
{
    if (!variable_struct_exists(global.playerActionStock, _actionId)) return true;
    
    if (global.playerActionStock[$ _actionId] <= 0) return false;
    
    global.playerActionStock[$ _actionId] -= 1;
    return true;
}

///@description Devolve 1 unidade ao estoque.
function action_return_stock(_actionId)
{
    if (!variable_struct_exists(global.playerActionStock, _actionId)) return;
    
    global.playerActionStock[$ _actionId] += 1;
}



























