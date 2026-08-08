///@description Cria um efeito de tremor na tela.

///@param {Real} _force O quão forte é o tremor.

function gfScreenShake(_force = 0)
{
    //Se o objeto n existe, cria um
    if (!instance_exists(obj_screenShake))
    {
        instance_create_depth(0,0,-1000, obj_screenShake);
    }
    //screeShake
    with (obj_screenShake)
    {
        if _force > force
        {
            force = _force;
        }
    }
}