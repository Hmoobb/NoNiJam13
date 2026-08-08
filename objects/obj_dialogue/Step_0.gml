var _y = bbox_bottom +margim
var _collPlayer = collision_rectangle(x -larg /2, _y, x +larg /2, _y +alt, obj_player, 1, 1);
if (_collPlayer)
{
    if (keyboard_check_released(vk_enter))
    {
        with (_collPlayer) 
        {
            if (state != stateDialogue or state != dialogue)
            {
                state = dialogue;
                dialogueNpc = other.id;
            }
        }
    }
}
else
{
    image_blend = c_white
}