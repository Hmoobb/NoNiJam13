///Create gridShift
///@param {Asset.GMObject} _owner Quem recebera a logica.
function playerCreateGridshift(_owner) constructor
{
    owner = _owner;
    
    //@description (Imagine que esse é o create do player)
    createApply = function()
    {
        with (owner)
        {
            actions     = array_create(global.qtSlot, "waiting");
            actionIndex = 0;
            
            //copia o que foi montado na estratégia
            array_copy(actions, 0, global.playerActions, 0, global.qtSlot);
            
            var _level  = global.levelCatalog[global.currentLevel];
            var _spawn  = variable_struct_exists(_level, "playerSpawn") ? _level.playerSpawn : {gridX: 0, gridY: 0};
            //posição inicial no grid
            gridX = _spawn.gridX;
            gridY = _spawn.gridY;
            
            facing = "top";
            
            //Muda sprite
            var _typeData = global.entityTypeCatalog[$ entityType];
            if (_typeData != undefined && variable_struct_exists(_typeData, "sprite"))
            {
                sprite_index = _typeData.sprite;
            }
            
            entity_register(id);
            entity_set_actions(id, global.playerActions, global.playerAllowedActions);
        }
    }
}