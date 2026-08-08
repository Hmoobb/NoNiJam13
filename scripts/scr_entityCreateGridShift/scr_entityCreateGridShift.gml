///Create da entidade de gridshift
///@param {Asset.GMObject} _owner Id da entidade que vai receber a logica.
function entityCreateGridshift(_owner) constructor
{
    owner = _owner;
    
    //@description (Imagine que esse é o create da entidade)
    createApply = function()
    {
        with (owner)
        {
            actions     = array_create(global.qtSlot, "waiting");
            actionIndex = 0;
            
            //Direção
            facing = "bottom";
            
            //Muda sprite
            var _typeData  = global.entityTypeCatalog[$ entityType];
            if (_typeData != undefined && variable_struct_exists(_typeData, "sprite"))
            {
                sprite_index = _typeData.sprite;
            }
            
            entity_register(id);
        }
    }
}