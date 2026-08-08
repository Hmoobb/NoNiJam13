step.stepApply();

#region BUFFERS E DEBUFFERS WORDMAP

#region obj_swipeCollider

if (instance_exists(obj_swipeCollider))
{
    //Objeto referente
    var _obj  = obj_swipeCollider;
    //Verifica colisão
    var _coll = instance_place(x,y, _obj)
    if (_coll)
    {
        //Aplica o buff
        accelBuff = _obj.accel;
    }
    else
    {
        //Reseta o buff
        accelBuff = accelDefault;
    }
}

#endregion
#endregion