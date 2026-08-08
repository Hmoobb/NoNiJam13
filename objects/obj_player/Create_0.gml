playerCreateLogic(playerLogicMode.GRIDSHIFT);

entityType = "player";
create.createApply();

//Referencia ao tipo de entidade
var _typeData = global.entityTypeCatalog[$ entityType];

tickMin = (_typeData != undefined && variable_struct_exists(_typeData, "tickMin")) ? _typeData.tickMin : 1;
tickMax = (_typeData != undefined && variable_struct_exists(_typeData, "tickMax")) ? _typeData.tickMax : 1;
tickCooldown = irandom_range(0, max(0, tickMax - 1)); // desincroniza quem nasce junto
