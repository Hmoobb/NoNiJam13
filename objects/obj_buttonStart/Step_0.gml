//Mouse em cima
var _mseIn        = position_meeting(mouse_x, mouse_y, id);
//Clicou e soltou com o direito
var _mseLeftClick = mouse_check_button_released(mb_left);

#region MOUSE INOUT
if (_mseIn and canAlter)        //MOUSE ENTER
{
    var _color  = irandom_range(200, 256);
    var _valueW = merge_color(color01, color02, _color)
    gfTweenInOut(imageScaleX*2, imageScaleY*2, textScale*2, _valueW);
    canAlter = false;   
}
else if (!_mseIn and !canAlter) //MOUSE LEAVE
{
    gfTweenInOut(imageScaleX, imageScaleY, textScale, imageBlend);
    canAlter = true;
}
#endregion

#region MOUSE CLICK
if (_mseIn and _mseLeftClick)
{
    gfTweenClick(imageScaleX*2.5, imageScaleY*2.5, textScale*2.5);
}
#endregion