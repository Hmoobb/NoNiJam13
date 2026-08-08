entityCreateLogic(entityLogicMode.GRIDSHIFT);

//Posição inicial no grid
gridX      = variPosGridX;
gridY      = variPosGridY;

entityType = "enemy00";
create.createApply();

//var _randomAction = global.enemyAllowedActions[irandom(array_length(global.enemyAllowedActions) - 1)];


//Referencia ao tipo de entidade
var _typeData = global.entityTypeCatalog[$ entityType];

tickMin = (_typeData != undefined && variable_struct_exists(_typeData, "tickMin")) ? _typeData.tickMin : 1;
tickMax = (_typeData != undefined && variable_struct_exists(_typeData, "tickMax")) ? _typeData.tickMax : 1;
tickCooldown = irandom_range(0, max(0, tickMax -1));