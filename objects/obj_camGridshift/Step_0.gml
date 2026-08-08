switch (camMode)
{
    case "free"  : camera_update_free();   break;
    case "locked": camera_update_locked(); break;
    case "focus" :                         break;
}

camX += (zoomTargetX -camX) *lerpSpeed;
camY += (zoomTargetY -camY) *lerpSpeed;
zoom += (zoomTarget  -zoom) *zoomSpeed;

var _w = viewW *zoom;
var _h = viewH *zoom;
camera_set_view_size(camId, _w, _h);
camera_set_view_pos(camId, camX -_w/2, camY -_h/2);

//volta ao modo locked quando não há mais cadeia ativa
if (camMode == "focus" && !global.chainActive)
{
    camMode    = "locked";
    zoomTarget = 1;
    lerpSpeed  = 0.1;
    zoomSpeed  = 0.1;
}

//Quando não tá em foco e acabou
if (global.pendingOutcome != "" && camMode == "locked")
{
    var _outcome = global.pendingOutcome;
    
    global.pendingOutcome = "";
    
    if (_outcome == "victory")
    {
        game_trigger_victory();
    }
    else if(_outcome == "defeat")
    {
        game_trigger_defeat();
    }
}

//Zoomzin
if (keyboard_check(vk_space))
{
    camera_zoom_pulse(0.7, 20);
}