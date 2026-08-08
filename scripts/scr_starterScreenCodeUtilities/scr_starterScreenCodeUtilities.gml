///@description Muda o menu.

///@param {Asset.GMObject} _nextMenu    Proximo menu.
///@param {Asset.GMObject} _currentMenu Menu atual.

function menuGoto(_nextMenu, _currentMenu)
{
    //Cria o novo menu
    var _new = instance_create_layer(0,0, "ins_ins", _nextMenu);
    
    //Destroi o atual
    instance_destroy(_currentMenu);
    
    //Retorna o novo menu
    return _new;
}