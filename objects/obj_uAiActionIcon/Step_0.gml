if (mouse_check_button_pressed(mb_left))
{
    var _half = uAiSize /2;
    if
    (
        mouse_x >= x -_half && mouse_x <= x +_half &&
        mouse_y >= y -_half && mouse_y <= y +_half
    )
    {
        
        //só seleciona se ainda tiver estoque
        if
        (
            !variable_struct_exists(global.playerActionStock, actionId) ||
            global.playerActionStock[$ actionId] > 0
        )
        {
            obj_uAiPrepManager.selectedAction = actionId;
            obj_uAiPrepManager.inputConsumed  = true;
            
            gamefeel_on_action_selected(actionId); //GAMEFEEL TODO
        }
    }
}