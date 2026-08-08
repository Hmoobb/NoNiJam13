switch (state)
{
    case "out":
        alpha += nextSpeed;
        if (alpha >= 1)
        {
            alpha = 1;
            state = "switch";
        }
    break;
    
    case "switch":
        room_goto(nextRoom);
        state = "in";
    break;
    
    case "in":
        alpha -= nextSpeed;
        if (alpha <= 0)
        {
            alpha = 0;
            state = "idle";
        }
    break;
}