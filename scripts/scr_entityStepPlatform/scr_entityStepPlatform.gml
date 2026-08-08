///Step da entidade de plataforma
///@param {Asset.GMObject} _owner Id da entidade que vai receber a logica.
function entityStepPlatform(_owner) constructor
{
    owner = _owner;
    
    //@description (Imagine que esse é o step da entidade)
    stepApply = function()
    {
        with (owner)
        {
        }
    }
}