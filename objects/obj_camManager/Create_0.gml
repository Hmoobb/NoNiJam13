//Alvo
target  = noone;
state   = noone;

camS    = 1;
camW    = camera_get_view_width (view_camera[0]);
camH    = camera_get_view_height(view_camera[0]);

//Adendo sobre ao tamanho da cam com o zoom.
zoomIn  = 32;
zoomOut = 32;


#region MAQUINA DE ESTADOS
//Zoom com o mouse
zoom = function()
{
    if (mouse_wheel_up())
    {
        camS -= zoomIn;
    }
    
    if (mouse_wheel_down())
    {
        camS += zoomOut;
    }
    
    camera_set_view_size(view_camera[0], camW*camS, camH*camS);
}

//Segue um objeto definido
followObj = function(_target)
{
    if (instance_exists(_target))
    {
        target = _target;
        
        var _viewW = camera_get_view_width (view_camera[0])/2;
        var _viewH = camera_get_view_height(view_camera[0])/2;
        
        camera_set_view_pos(view_camera[0], x -_viewW,y -_viewH);
        
        x = lerp(x, target.x, .1);
        y = lerp(y, target.y, .1);
        round(x)
        round(y)
    }
    else 
    {
        state = followNoone;
    }
}

//Segue ninguem
followNoone = function()
{
    state = noone;
}
state = followObj;
#endregion