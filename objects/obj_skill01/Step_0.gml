if (!active) return;

var _mouseIn    = position_meeting(mouse_x, mouse_y, id);
var _mouseClick = mouse_check_button_pressed(mb_left);
image_blend = c_white;

//Mouse sobre
if (_mouseIn)
{
    image_blend = c_lime;
    //Mouse clique
    if (_mouseClick)
    {
        image_blend = c_red;
        
        //TODO verificar se pode comprar o upgrade
        //Libera os alvos
        var _qtd = array_length(target);
        if (_qtd > 0)
        {
            //Passa pelos alvos
            for (var _i = 0; _i < _qtd; _i++)
            {
                //Salva o alvo atual
                var _curTarget = target[_i];
                
                if (_curTarget.active == false)
                {
                    _curTarget.active = true;
                }
            }
        }
    }
}