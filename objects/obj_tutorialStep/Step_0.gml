switch (phase)
{
    case "holdA":
        if (instance_exists(pointer)) pointer.kind = "click";
        
        timer += 1;
        if (timer >= holdA)
        {
            timer = 0;
            
            var _from_pos = tutorial_find_available_icon_pos("movement");
            if (_from_pos == noone)
            {
                phase = "done";
                break;
            }
            
            var _to_pos = tutorial_find_empty_slot_pos();
            fromX = _from_pos[0];
            fromY = _from_pos[1];
            toX   = _to_pos[0];
            toY   = _to_pos[1];
            
            if (instance_exists(pointer))
            {
                pointer.x = fromX;
                pointer.y = fromY;
            }
            
            phase = "move";
        }
    break;
        
    case "move":
        if (instance_exists(pointer)) pointer.kind = "drag";
        
        timer += 1;
        var _t = clamp(timer / moveDuration, 0, 1);
        
        if (instance_exists(pointer))
        {
            pointer.x = lerp(fromX, toX, _t);
            pointer.y = lerp(fromY, toY, _t);
        }
        
        if (timer >= moveDuration)
        {
            timer = 0;
            repeatCount += 1;
            
            phase = (repeatCount >= repeatMax) ? "done" : "holdA";
        }
    break;
        
    case "done":
        if (instance_exists(pointer)) instance_destroy(pointer);
        instance_destroy();
    break;
}