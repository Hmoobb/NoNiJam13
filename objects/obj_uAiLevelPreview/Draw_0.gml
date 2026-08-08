//Célula
draw_set_alpha(0.5);
draw_set_color(c_black);
draw_rectangle(panelX, panelY, panelX +panelW, panelY +panelH, false);
draw_set_alpha(1);

//grade de referência
draw_set_color(c_dkgray);
for (var _x = 0; _x <= gridSize; _x++)
{
    var _px = panelX +_x *cellSize;
    draw_line(_px, panelY, _px, panelY +panelH);
}
for (var _y = 0; _y <= gridSize; _y++)
{
    var _py = panelY +_y *cellSize;
    draw_line(panelX, _py, panelX +panelW, _py);
}
draw_set_color(c_white);

//inimigos no preview
var _level = global.levelCatalog[global.currentLevel];
for (var _i = 0; _i < array_length(_level.enemies); _i++)
{
    var _data = _level.enemies[_i];
    var _typeData = global.entityTypeCatalog[$ _data.type];
    if (_typeData == undefined) continue;
    
    var _px = panelX +_data.gridX *cellSize +cellSize /2;
    var _py = panelY +_data.gridY *cellSize +cellSize /2;
    
    draw_sprite(_typeData.sprite, 0, _px, _py);
}

//Itens
if (variable_struct_exists(_level, "items"))
{
    for (var _i = 0; _i < array_length(_level.items); _i++)
    {
        var _data = _level.items[_i];
        var _typeData = global.entityTypeCatalog[$ _data.type];
        if (_typeData == undefined) continue;
        
        var _px = panelX +_data.gridX *cellSize +cellSize /2;
        var _py = panelY +_data.gridY *cellSize +cellSize /2;
        
        var _spr = _typeData.sprite
        
        var _sin = 2* sin(get_timer()/100000)
        
        draw_sprite_ext(_spr, 0, _px, _py +_sin, 1, 1, image_angle, image_blend, image_alpha);
    }
}

//Player
for (var _i = 0; _i < 1; _i++)
{
    var _spawn  = variable_struct_exists(_level, "playerSpawn") ? _level.playerSpawn : {gridX: 0, gridY: 0};
    
    var _playerPx = panelX +_spawn.gridX *cellSize +cellSize /2;
    var _playerPy = panelY +_spawn.gridY *cellSize +cellSize /2;
    
    draw_sprite(spr_playerGridshiftAll, 0, _playerPx, _playerPy);
}