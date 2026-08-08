if (mouse_check_button_pressed(mb_left) && !inputConsumed && selectedAction != "")
{
    gamefeel_on_selection_cancelled(selectedAction); //GAMEFEEL TODO
    
    selectedAction = "";
}