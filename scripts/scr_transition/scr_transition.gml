///@description Room go to bem bom
function transition_to_room(_nextRoom)
{
    with (obj_transitionFade)
    {
        nextRoom = _nextRoom;
        state    = "out";
    }
}