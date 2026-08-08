#region DANO COM BASE NA CRIAÇÂO DE UMA INSTANCIA
///@description Cria a instancia de dano.

///@param {Asset.GMObject} _attackType Objeto/Tipo de hitBox/Ataque.

function damageExecute01(_attackType)
{
    if (!instance_exists(_attackType))
    {
        //Checagem de layer
        checkLayer("ins_attack", depth);
        
        //Bbox da mask de colisão
        var _mLeft   = sprite_get_bbox_left  (spr_playerMaskCollision);
        var _mTop    = sprite_get_bbox_top   (spr_playerMaskCollision);
        var _mRight  = sprite_get_bbox_right (spr_playerMaskCollision);
        var _mBottom = sprite_get_bbox_bottom(spr_playerMaskCollision);
        
        //Offset do origin
        var _xoff = sprite_get_xoffset(spr_playerMaskCollision);
        var _yoff = sprite_get_yoffset(spr_playerMaskCollision);
        
        //Centro da mascara de colisão
        var _centerX = x -_xoff +(_mLeft +_mRight)  *0.5;
        var _centerY = y -_yoff +(_mTop  +_mBottom) *0.5;
        
        //Metade da largura/altura da mascara de colisão.
        var _maskHalfW = (_mRight -_mLeft) *0.5;
        var _maskHalfH = (_mBottom -_mTop) *0.5;
        
        //Posições de criação
        var _damageDirX = _centerX + lengthdir_x(_maskHalfW, face *90);
        var _damageDirY = _centerY + lengthdir_y(_maskHalfH, face *90);
        
        //Correção de posição
        var _addX = face == 2 ? _damageDirX -5 : _damageDirX + (face == 0 ? 5 : 0);
        var _addY = face == 1 ? _damageDirY -5 : (face == 3 ? _damageDirY +5 : _damageDirY);
        
        //Cria o ataque
        var _ins =instance_create_layer(_addX, _addY, "ins_attack", _attackType);
        
        //Ajusta direção da hitbox, Porque sim
        with (_ins)
        {
            switch (other.face)
            {
                //Right
                case 0:
                    image_angle  = 0;
                    image_xscale = 1;
                break;
                //Up
                case 1:
                    image_angle  = 90;
                    image_xscale = 1;
                break;
                //Left
                case 2:
                    image_angle  = 0;
                    image_xscale = -1;
                break;
                //Down
                case 3:
                    image_angle  = -90;
                    image_xscale = 1;
                break;
            }
        }
    }
}

///@description Destroi a instancia do dano.

///@param {Asset.GMObject} _attackType Objeto/Tipo de hitBox/Ataque.

function damageExit01(_attackType)
{
    with (_attackType)
    {
        instance_destroy();
    }
}
#endregion

#region DANO COM BASE NA PROPRIA INSTANCIA

function damageExecute02()
{
    
}

function damageExit02()
{
    
}

#endregion



///@description Executa o perde vida.

///@param {Real} _knockbackForce    Quão longe vai o knockback.
///@param {Real} _knockbackFriction Velocidade de parada.
///@param {Real} _stunDelay         Tempo parado após o dano.

function damageAdd(_knockbackForce, _knockbackFriction, _stunDelay)
{
    
    //Colisão com QUALQUER objeto no jogo
    var _targetList = ds_list_create();
    var _target     = instance_place_list(x, y, all, _targetList, 0);
    
    //Se encostou em algo
    if (_target > 0)
    {
        //Passa por CADA UM dos alvos atingidos pelo ataque
        for (var _i = 0; _i < _target; _i++)
        {
            //Pega as instancias da lista
            var _t = _targetList[| _i];
            
            if (!variable_instance_exists(_t, "immune"))      return;
            if (!variable_instance_exists(_t, "immuneTimer")) return;
            
            with (_t)
            {
                //TROCA ESTADO
                if (!immune)
                {
                    //MUDA ESTADO
                    state = stateDamage;
                    
                    knockbackForce    = _knockbackForce;
                    knockbackFriction = _knockbackFriction;
                    stunTimer         = _stunDelay;
                    knockbackDir      = point_direction(other.x, other.y, x, y);
                }
            }
        }
    }
    ds_list_destroy(_targetList);
}