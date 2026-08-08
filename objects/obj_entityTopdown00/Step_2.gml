#region DEBBUGER

var _mousePos    = position_meeting(mouse_x, mouse_y, self);
var _mouseClickR = mouse_check_button_pressed(mb_right);

if (_mousePos and _mouseClickR)
{
    //feather ignore GM1017
    state = get_string("Digite o estado, TUDO MAIUSCULO", "IDLE");
}
#endregion