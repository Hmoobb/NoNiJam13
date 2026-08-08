var _level = global.levelCatalog[global.currentLevel];
var _size  = variable_struct_exists(_level, "gridSize") ? _level.gridSize : 9;

gridW    = _size;
gridH    = _size;
cellSize = global.cellS;

//Centraliza na room
gridOriginX = (room_width  -gridW *cellSize) /2;
gridOriginY = (room_height -gridH *cellSize) /2;

gridData = array_create(gridW *gridH, noone); //Ocupação

depth = 1000;