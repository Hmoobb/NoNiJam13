///@description Desenha o sprite de uma ação (ou um fallback) numa posição
function action_draw_icon(_actionId, _x, _y, _alpha = 1)
{
    var _data = action_get_data(_actionId);
    if (_data == undefined) return;
    
    draw_set_alpha(_alpha);
    
    if (variable_struct_exists(_data, "icon") && _data.icon != -1)
    {
        draw_sprite(_data.icon, 0, _x, _y);
    }
    else
    {
        //fallback caso não tiver sprite
        draw_rectangle(_x -16, _y -16, _x +16, _y +16, false);
    }
    draw_set_alpha(1);
}