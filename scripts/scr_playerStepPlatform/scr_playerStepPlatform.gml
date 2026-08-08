///PLATFORM
///@param {_owner} _owner Quem recebera a logica
function playerStepPlatform(_owner) constructor
{
    owner = _owner;
    
    //@description (Imagine que esse é o step do player)
    apply = function()
    {
        #region INPUTS MAP
        var _jump  = keyboard_set_map(vk_space, vk_up);
        
        #endregion
        
        with (owner)
        {
            #region STEP
            
            playerControlInputs();
            
            #region INPUTS
            _jump  = keyboard_check_pressed(vk_up);
            
            #endregion
            
            #region MOVIMENTAÇÂO CONDIÇÕES
            //Define direção
            var _h = right - left;
            
            //Define a força (velocidade)
            velH = _h * maxVelH 
            #endregion
            
            #region GRAVIDADE
            //Colisão com objeto
            var _onFloor =  place_meeting(x, y+1, global.listSolidColliders);
            var _grav    = .3;
            var _jumpFor =  8;
            //Colisão com tilemap
            var _tlMapLeftBottom  = tilemap_get_at_pixel(global.tlId, bbox_left  +1, bbox_bottom +1);
            var _tlMapRightBottom = tilemap_get_at_pixel(global.tlId, bbox_right -1, bbox_bottom +1);
            var _tlCenterBottom   = tilemap_get_at_pixel(global.tlId, (bbox_left + bbox_right) div 2, bbox_bottom +1);
            var _tlOnFloor        = (_tlMapLeftBottom or _tlMapRightBottom or _tlCenterBottom);
            
            //Aplica a gravidade
            if (!_onFloor) velV += _grav;
            
            //Aplica o pulo
            if ((_onFloor or _tlOnFloor) and _jump)
            {
                velV = -_jumpFor;
            }
            
            //Limitando a velocidade
            velV = clamp(velV, -maxVelV*_jumpFor, maxVelV*_jumpFor);
            #endregion
            
            #endregion
            
            
            #region END STEP
            
            var _tlSize = 16;
            //MOVIMENTAÇÂO E COLISÂO HORIZONTAL
            #region OBJETO
            repeat (abs(velH))
            {
                var _velh = sign(velH);
                if (place_meeting(x +_velh, y, global.listSolidColliders))
                {
                    velH = 0;
                    break;
                }
                else
                {
                    x += _velh;
                }
            }            
            #endregion
            
            #region TILEMAP
            var _tlDirX   = (velH > 0) ? bbox_right +velH : bbox_left +velH;
            
            var _tlLeft   = tilemap_get_at_pixel(global.tlId, _tlDirX, bbox_top);
            var _tlRight  = tilemap_get_at_pixel(global.tlId, _tlDirX, bbox_bottom -1);
            
            if (_tlLeft or _tlRight)
            {
                //Esquerda para direita
                if (velH > 0)
                {
                    var _tlBboxLeft = (_tlDirX div _tlSize) *_tlSize;
                    x = _tlBboxLeft + (x -bbox_right);
                    //screenShake(1)
                }
                //Direita para esquerda
                else if (velH < 0)
                {
                    var _tlBboxRight = (_tlDirX div _tlSize) *_tlSize +_tlSize;
                    x = _tlBboxRight + (x -bbox_left);
                    //screenShake(1)
                }
                velH = 0;
            }
            #endregion
            
            //MOVIMENTAÇÂO E COLISÂO VERTICAL
            #region OBJETO
            repeat (abs(velV))
            {
            	var _velv = sign(velV);
                if (place_meeting(x, y +_velv, global.listSolidColliders))
                {
                    velV = 0
                    break;
                }
                else
                {
                	y += _velv;
                }
            }            
            #endregion
            
            #region TILEMAP
            var _tlDirY   = (velV > 0) ? bbox_bottom +velV : bbox_top +velV;
            
            var _tlBottom = tilemap_get_at_pixel(global.tlId, bbox_left  +1, _tlDirY);
            var _tlTop    = tilemap_get_at_pixel(global.tlId, bbox_right -1, _tlDirY);
            var _tlCenter = tilemap_get_at_pixel(global.tlId, (bbox_left + bbox_right) div 2, _tlDirY);
            
            if (_tlBottom or _tlTop or _tlCenter)
            {
                //Cima para baixo
                if (velV > 0)
                {
                    var _tlBboxTop = (_tlDirY div _tlSize) *_tlSize;
                    y = _tlBboxTop + (y -bbox_bottom);
                    //screenShake(1)
                }
                //Baixo para cima
                else if (velV < 0)
                {
                    var _tlBboxBottom = (_tlDirY div _tlSize) *_tlSize + _tlSize;
                    y = _tlBboxBottom + (y -bbox_top);
                    //screenShake(1)
                }
                velV = 0;
            }
            
            depthCorrection();
            #endregion
            #endregion
        }
    }
}