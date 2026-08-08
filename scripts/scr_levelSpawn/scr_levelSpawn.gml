///@description Cria os inimigos do nível atual, lendo do levelCatalog
function level_spawn_enemies()
{
    
    //limpa qualquer resíduo de reação em cadeia de uma wave anterior AMÉM
    global.reactionQueue     = [];
    global.reactionQueueNext = [];
    global.chainActive       = false;
    global.chainReactionCount = 0;
    
    var _level = global.levelCatalog[global.currentLevel];
    
    for (var _i = 0; _i < array_length(_level.enemies); _i++)
    {
        var _data = _level.enemies[_i];
        var _inst = instance_create_depth(0, 0, 0, obj_entityGridshift00);
        
        _inst.entityType = _data.type;
        
        entityCreateLogic(entityLogicMode.GRIDSHIFT);
        _inst.create.createApply();
        
        _inst.gridX = _data.gridX;
        _inst.gridY = _data.gridY;
        
        entity_set_actions(_inst.id, _data.actions, global.enemyAllowedActions);
        
        entity_place_on_grid(_inst.id);
    }
}

///@description Cria os itens do nível atual, lendo do levelCatalog
function level_spawn_items()
{
    var _level = global.levelCatalog[global.currentLevel];
    if (!variable_struct_exists(_level, "items")) return;
    
    for (var _i = 0; _i < array_length(_level.items); _i++)
    {
        var _data = _level.items[_i];
        var _inst = instance_create_depth(0, 0, 0, obj_entityGridshift00);
        
        _inst.entityType = _data.type;
        
        var _typeData = global.entityTypeCatalog[$ _inst.entityType];
        if (_typeData != undefined && variable_struct_exists(_typeData, "sprite"))
        {
            _inst.sprite_index = _typeData.sprite;
        }
        
        entity_register(_inst.id);
        
        _inst.gridX = _data.gridX;
        _inst.gridY = _data.gridY;
        entity_place_on_grid(_inst.id);
    }
}