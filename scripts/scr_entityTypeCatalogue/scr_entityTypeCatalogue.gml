//---------Globais de upgrade---------//

global.qtSlotBonus = 0;
global.pendingSlotBonus = 0;

//------------------------------------//

global.entityTypeCatalog = 
{
    player:
    {
        sprite: spr_playerGridshiftAll,
        collisionRadius: 1,
        hostile: false,
        onCollision: function(_self, _other)
        {
            var _other_data = global.entityTypeCatalog[$ _other.entityType];
            if (_other_data == undefined) return;
            
            if (_other_data.hostile)
            {
                gamefeel_on_enemy_defeated(_other, _self); //GAMEFEEL TODO
                entity_trigger_death(_other, "collision");
            }
            else if (variable_struct_exists(_other_data, "collectible") && _other_data.collectible)
            {
                if (variable_struct_exists(_other_data, "onCollected"))
                {
                    _other_data.onCollected(_other, _self);
                }
                entity_trigger_death(_other, "collected");
            }
        },
        onDeath: function(_self) {}
    },
    
    enemy00:
    {
        sprite: spr_gridshiftEntity00,
        deathVfx: spr_deathVfx00,
        collisionRadius: 1,
        hostile: true,
        tickMin: 1, tickMax: 2,
        
        onCollision: function(_self, other)
        {
            //inimigo não decide nada ao colidir quem reage é o player
        },
        
        onDeath: function(_self)
        {
            reaction_queue_event(_self.gridX, _self.gridY, 2, "explode_same_type", _self.entityType);
        }
    },
    
    enemy01:
    {
        sprite: spr_gridshiftEntity01,
        deathVfx: spr_deathVfx01,
        collisionRadius: 1,
        hostile: true,
        tickMin: 1, tickMax: 1,
        
        onCollision: function(_self, _other)
        {
            //inimigo não decide nada ao colidir quem reage é o player
        },
        onDeath: function(_self)
        {
            reaction_queue_event(_self.gridX, _self.gridY, 2, "explode_same_type", _self.entityType);
        }
    },
    enemy02:
    {
        sprite: spr_gridshiftEntity02,
        deathVfx: spr_deathVfx01,
        collisionRadius: 1,
        hostile: true,
        tickMin: 1, tickMax: 1,
        
        onCollision: function(_self, _other)
        {
            //inimigo não decide nada ao colidir quem reage é o player
        },
        onDeath: function(_self)
        {
            reaction_queue_event(_self.gridX, _self.gridY, 2, "explode_same_type", _self.entityType);
        }
    },
    enemy03:
    {
        sprite: spr_gridshiftEntity03,
        deathVfx: spr_deathVfx01,
        collisionRadius: 1,
        hostile: true,
        tickMin: 1, tickMax: 1,
        
        onCollision: function(_self, _other)
        {
            //inimigo não decide nada ao colidir quem reage é o player
        },
        onDeath: function(_self)
        {
            reaction_queue_event(_self.gridX, _self.gridY, 3, "explode_same_type", _self.entityType);
        }
    },
    enemy04:
    {
        sprite: spr_gridshiftEntity04,
        deathVfx: spr_deathVfx01,
        collisionRadius: 1,
        hostile: true,
        tickMin: 1, tickMax: 1,
        
        onCollision: function(_self, _other)
        {
            //inimigo não decide nada ao colidir quem reage é o player
        },
        onDeath: function(_self)
        {
            reaction_queue_event(_self.gridX, _self.gridY, 4, "explode_same_type", _self.entityType);
        }
    },
    enemy05:
    {
        sprite: spr_gridshiftEntity05,
        deathVfx: spr_deathVfx01,
        collisionRadius: 1,
        hostile: true,
        tickMin: 1, tickMax: 1,
        
        onCollision: function(_self, _other)
        {
            //inimigo não decide nada ao colidir quem reage é o player
        },
        onDeath: function(_self)
        {
            reaction_queue_event(_self.gridX, _self.gridY, 2, "explode_same_type", _self.entityType);
        }
    },
    enemy06:
    {
        sprite: spr_gridshiftEntity06,
        deathVfx: spr_deathVfx01,
        collisionRadius: 1,
        hostile: true,
        tickMin: 1, tickMax: 1,
        
        onCollision: function(_self, _other)
        {
            //inimigo não decide nada ao colidir quem reage é o player
        },
        onDeath: function(_self)
        {
            reaction_queue_event(_self.gridX, _self.gridY, 2, "explode_same_type", _self.entityType);
        }
    },
    enemy07:
    {
        sprite: spr_gridshiftEntity07,
        deathVfx: spr_deathVfx01,
        collisionRadius: 1,
        hostile: true,
        tickMin: 1, tickMax: 1,
        
        onCollision: function(_self, _other)
        {
            //inimigo não decide nada ao colidir quem reage é o player
        },
        onDeath: function(_self)
        {
            reaction_queue_event(_self.gridX, _self.gridY, 3, "explode_same_type", _self.entityType);
        }
    },
    
    //--------------ITENS--------------//
    
    itemSlotExpander:
    {
        sprite: spr_itemSlot01,
        collisionRadius: 1,
        hostile: false,
        collectible: true,
        onCollected: function(_self, _collector)
        {
            global.pendingSlotBonus += 1;
            gamefeel_on_item_collected(_self, _collector); //GAMEFEEL TODO
        },
        onCollision: function(_self, _other) {},
        onDeath: function(_self) {}
    }
}

//--------------------------------------------------//

global.reactionQueue     = []; //eventos a processar ESTE tick
global.reactionQueueNext = []; //eventos gerados agora, processados no PRÓXIMO tick

///@description Agenda uma reação pra ser resolvida no próximo tick
function reaction_queue_event(_gx, _gy, _radius, _reaction_id, _source_type)
{
    var _event =
    {
        gx        : _gx,
        gy        : _gy,
        radius    : _radius,
        reactionId: _reaction_id,
        sourceType: _source_type
    };
    array_push(global.reactionQueueNext, _event);
}

//Lista de reações
global.reactionCatalog =
{
    explode_same_type: function(_event)
    {
        var _cells = grid_get_area(_event.gx, _event.gy, _event.radius);
        
        for (var i = 0; i < array_length(_cells); i++)
        {
            var _cx = _cells[i][0];
            var _cy = _cells[i][1];
            var _occupant = grid_get(_cx, _cy);
            
            if (_occupant != noone && instance_exists(_occupant))
            {
                if (_occupant.entityType == _event.sourceType)
                {
                    entity_trigger_death(_occupant);
                }
            }
        }
    }
}

///@description Aciona o onDeath do tipo da entidade e a destrói.
function entity_trigger_death(_inst, _reason = "unknow")
{
    if (!instance_exists(_inst)) return;
    
    gamefeel_on_entity_death(_inst, _reason);
    
    var _typeData = global.entityTypeCatalog[$ _inst.entityType];
    
    if (_typeData != undefined && variable_struct_exists(_typeData, "deathVfx"))
    {
        var _vfx = instance_create_depth(_inst.x, _inst.y, _inst.depth, obj_deathVfx);
        _vfx.sprite_index = _typeData.deathVfx;
        _vfx.image_speed  = 1; //toca a animação 1x
    }
    
    if (_typeData != undefined && variable_struct_exists(_typeData, "onDeath"))
    {
        _typeData.onDeath(_inst);
    }
    
    instance_destroy(_inst);
}

///@description Resolve todos os eventos da fila atual.
function process_reaction_queue()
{
    if (array_length(global.reactionQueue) == 0) return;
    
    global.chainActive = true;
    var _affectedCells = [];
    
    for (var _i = 0; _i < array_length(global.reactionQueue); _i++)
    {
        var _event = global.reactionQueue[_i];
        var _reactionFunc = global.reactionCatalog[$ _event.reactionId];
        if (_reactionFunc != undefined)
        {
            _reactionFunc(_event);
        }
        array_push(_affectedCells, [_event.gx, _event.gy]);
        
        gamefeel_on_chain_link(_event, global.chainReactionCount +_i);
    }
    
    global.chainReactionCount += array_length(global.reactionQueue);
    
    var _isFinalWave = (array_length(global.reactionQueueNext) == 0);
    camera_focus_chain(_affectedCells, _isFinalWave);
    
    if (_isFinalWave)
    {
        gamefeel_on_chain_end(global.chainReactionCount);
        with (obj_deathVfx)
        {
            image_speed = 0.1; //toca mais devagar durante o "clímaix"
        }
        global.chainActive = false;
        global.chainReactionCount = 0; //reseta pra próxima cadeia
    }
}

///@description Verifica sobreposição de área entre entidades e dispara onCollision.
function check_entity_collisions()
{
    for (var _i = 0; _i < array_length(global.entities); _i++)
    {
        var _e = global.entities[_i];
        if (!instance_exists(_e)) continue;
        
        var _typeData = global.entityTypeCatalog[$ _e.entityType];
        if (_typeData == undefined || _typeData.collisionRadius <= 0) continue;
        
        var _cells = grid_get_area(_e.gridX, _e.gridY, _typeData.collisionRadius);
        for (var _c = 0; _c < array_length(_cells); _c++)
        {
            var _occupant = grid_get(_cells[_c][0], _cells[_c][1]);
            
            if (_occupant != noone && _occupant != _e && instance_exists(_occupant))
            {
                //show_debug_message("PAR ENCONTRADO: " + _e.entityType + " x " + _occupant.entityType); // NOVO
                //if (variable_struct_exists(_typeData, "onCollision")) {
                    //_typeData.onCollision(_e, _occupant);
                //}
               
                if (_occupant.entityType == _e.entityType) continue;
                
                if (variable_struct_exists(_typeData, "onCollision"))
                {
                    _typeData.onCollision(_e, _occupant);
                }
            }
        }
    }
}