function show_announcement(_sprite, _message, _nextRoom, _duration = 200)
{
    global.announceSprite   = _sprite;
    global.announceMessage  = _message;
    global.announceNextRoom = _nextRoom;
    global.announceDuration = _duration;
    transition_to_room(rm_announcement);
}