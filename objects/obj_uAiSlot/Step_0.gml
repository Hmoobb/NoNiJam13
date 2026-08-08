if (mouse_check_button_pressed(mb_left))
{
    var _half = uAiSize /2;
    if
    (
        mouse_x >= x - _half && mouse_x <= x + _half &&
        mouse_y >= y - _half && mouse_y <= y + _half
    )
    {
        obj_uAiPrepManager.inputConsumed = true;
        
        var _selected = obj_uAiPrepManager.selectedAction;
        
        if (_selected != "")
        {
            //devolve estoque de quem já estava aqui (se não for "waiting")
            if (occupiedId != "waiting")
            {
                action_return_stock(occupiedId);
            }
            
            //consome estoque da nova ação
            if (action_try_consume_stock(_selected))
            {
                occupiedId = _selected;
                action_set_slot(slotIndex, _selected);
                
                //limpa seleção após uso
                obj_uAiPrepManager.selectedAction = "";
                
                gamefeel_on_selection_success(id, id); //GAMEFEEL TODO
            }
        }
        else if (occupiedId != "waiting")
        {
            gamefeel_on_drop_removed(slotIndex)
            //clicar num slot ocupado SEM nada selecionado limpar o slot
            action_return_stock(occupiedId);
            occupiedId = "waiting";
            action_set_slot(slotIndex, "waiting");
        }
    }
}