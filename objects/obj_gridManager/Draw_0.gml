//Desenha sprite
var _bgSprite = global.backgroundDefault;
var _level    = global.levelCatalog[global.currentLevel];

if (variable_struct_exists(_level, "background"))
{
    _bgSprite = _level.background;
}
else if (variable_struct_exists(global.backgroundBySize, string(gridW)))
{
    _bgSprite = global.backgroundBySize[$ string(gridW)];
}

var _bgW = gridW *cellSize;
var _bgH = gridH *cellSize;
draw_sprite_stretched(_bgSprite, 0, gridOriginX, gridOriginY, _bgW, _bgH);

//desenha linhas do grid
for (var _x = 0; _x <= gridW; _x++)
{
    var _px = gridOriginX +(_x *cellSize);
    draw_line_color(_px, gridOriginY, _px, gridOriginY +(gridH *cellSize), c_dkgray, c_dkgray);
}

for (var _y = 0; _y <= gridH; _y++)
{
    var _py = gridOriginY +(_y *cellSize);
    draw_line_color(gridOriginX, _py, gridOriginX +(gridW *cellSize), _py, c_dkgray, c_dkgray);
}


//zona de vitória (linha 0, topo) em verde
draw_set_alpha(0.3);
draw_set_color(c_green);

draw_rectangle
(
    gridOriginX, gridOriginY,
    gridOriginX +gridW *cellSize, gridOriginY +cellSize,
    false
);

//zona de derrota (última linha, embaixo) em vermelho
draw_set_color(c_red);
draw_rectangle
(
    gridOriginX, gridOriginY +(gridH - 1) *cellSize,
    gridOriginX +gridW *cellSize, gridOriginY +gridH *cellSize,
    false
);

draw_set_alpha(1);
draw_set_color(c_white);