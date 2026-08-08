//TODO criar vários pré sets de efeitos tween

//Salvando valores iniciais
imageScaleX = image_xscale;
imageScaleY = image_yscale;
imageAngle  = image_angle;
imageBlend  = image_blend;
//Controle de alteração
canAlter    = true;
//Controles da fonte
text_scale  = 2;
textScale   = text_scale;
fntPct      = .1;

#region TWEENS
//Efeito tween 01
gfTweenInOut = function(_valueX, _valueY, _valueZ, _valueW)
{
    //Fonte
    gfTween(id, "text_scale", _valueZ, tween_animation.elastic, 30);
    
    //Cor
    gfTween(id, "image_blend", _valueW, tween_animation.bounce, 30);
    
    //Escala
    gfTween(id, "image_xscale", _valueX, tween_animation.elastic, 30);
    gfTween(id, "image_yscale", _valueY, tween_animation.elastic, 30);
    
    //Angulo
    var _angValue = choose(-10, -5, 10, 5);
    gfTween(id, "image_angle", _angValue, tween_animation.bounce_in, 30, function()
    {
        //Retorna angulo
        gfTween(id, "image_angle", imageAngle, tween_animation.elastic_out, 15);
    });
}

//Efeito tween 02
gfTweenClick = function(_valueX, _valueY, _valueZ)
{
    //Escala
    gfTween(id, "image_xscale", _valueX, tween_animation.bounce, 15);
    gfTween(id, "image_yscale", _valueY, tween_animation.bounce, 15);
    
    //Fonte
    gfTween(id, "text_scale", _valueZ, tween_animation.elastic, 15);
    
    //Troca cor
    var _color = choose(c_black, c_gray, c_dkgray);
    gfTween(id, "image_blend", _color, tween_animation.circ_inout, 15, function()
    {
        //Retorna cor
        gfTween(id, "image_blend", imageBlend, tween_animation.elastic, 10);
        
        //Retorna fonte
        gfTween(id, "text_scale", textScale, tween_animation.elastic, 10);
        
        //Retarna escala
        gfTween(id, "image_xscale", imageScaleX, tween_animation.back, 10);
        gfTween(id, "image_yscale", imageScaleY, tween_animation.back, 10, function()
        {
            transition_to_room(rm_strategy);
        });
    });
}
#endregion