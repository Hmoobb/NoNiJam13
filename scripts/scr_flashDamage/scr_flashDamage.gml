///@description Cria uma imagem na tela.

///@param {Constant.Colour} _colour Define a cor da imagem.
///@param {Asset.GMSprite}  _image  Define a imagem que irá ser criada.

function gfFlashDamage(_colour = image_blend, _alpha = 1, _image = spr_flashDamage01)
{
    var _flash = instance_create_depth(0, 0, -10000, obj_flashDamage);
    _flash.sprite_index = _image;
    _flash.image_blend  = _colour;
    _flash.image_alpha  = _alpha;
}