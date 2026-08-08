var _level = global.levelCatalog[global.currentLevel];
var _size  = variable_struct_exists(_level, "gridSize") ? _level.gridSize : 9;
gridSize   = _size;

cellSize = global.cellS;
panelW   = _size *cellSize;
panelH   = _size *cellSize;

panelX = room_width  /2 -panelW /2;
panelY = 150;

rightX = panelX +panelW +60;
leftX  = panelX -60;
topY   = panelY;

sinWave = 0;