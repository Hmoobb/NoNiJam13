if (!active) return;

var _mouseIn    = position_meeting(mouse_x, mouse_y, id);
var _mouseClick = mouse_check_button_pressed(mb_left);

//Mouse sobre
if (_mouseIn)
{
    //Mouse clique
    if (_mouseClick)
    {
        //Não comprei
        var _buy   = false;
        //Pega os pontos
        var _point = variable_global_get(typeValue);
        
        if (_point >= buyValue)
        {
            //Atualiza os pontos
            variable_global_set(_point, _point -buyValue);
            
            //Comprei
            _buy = true;
        }
        
        //Se comprei
        if (_buy)
        {
            //Libera os alvos
            var _qtd = array_length(target);
            if (_qtd > 0)
            {
                //Passa pelos alvos
                for (var _i = 0; _i < _qtd; _i++)
                {
                    //Salva o alvo atual
                    var _curTarget = target[_i];
                    //Ativa o alvo
                    if (_curTarget.active == false)
                    {
                        _curTarget.active = true;
                    }
                }
            }
        }
    }
}