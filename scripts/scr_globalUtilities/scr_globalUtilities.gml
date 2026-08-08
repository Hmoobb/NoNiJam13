//Lista de colisores globais solidos (entidades e player)
global.listSolidColliders = [obj_collider00];

//Mascaras de colisão
global.maskCollisionPlayer = spr_playerMaskCollision;
global.maskCollisionEntity = spr_entityMaskCollision;

///@description Corretor de depth.
function depthCorrection()
{ 
    depth = -y
}

///@description Verifica se a layer correspondente existe, se não, cria com base no nome.

///@param {String}  _layerName  Nome da layer.
///@param {Real}    _layerDepth Depth(Profundidade) da layer.

function checkLayer(_layerName, _layerDepth)
{
    if (!layer_exists(_layerName))
    {
        layer_create(_layerDepth, _layerName);
    }
}

//Dimensões da tela
#macro guiW display_get_gui_width()
#macro guiH display_get_gui_height()




/*

lastFrame = floor(image_index)

//Pega o frame inteiro atual
var _currentFrame = floor(image_index);

//Verifica se o frame mudou (seja para frente ou quando reseta para 0)
if (_currentFrame != last_image) 
{
    screenShake(64);
    last_image = _current_frame; //Atualiza
}

*/