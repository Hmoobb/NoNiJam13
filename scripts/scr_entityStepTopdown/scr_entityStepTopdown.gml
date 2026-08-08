///Step da entidade de topdown
///@param {_owner} _owner Quem recebera a logica
function entityStepTopdown(_owner) constructor
{
    owner = _owner;
    
    //@description (Imagine que esse é o step da entidade)
    stepApply = function()
    {
        with (owner)
        {
            #region STEP
            
            #endregion
            
            state();
            
            /*
            #region END STEP colisão antiga
            //MOVIMENTAÇÂO E COLISÃO HORIZONTAL (Pixel Perfect)
            var _collX = instance_place(x +velH, y, global.listSolidColliders);
            if (_collX)
            {
                //Esquerda para direita
                if (velH > 0)
                {
                    x = _collX.bbox_left + (x - bbox_right);
                    state = "IDLE"
                }
                //Direita para esquerda
                else if (velH < 0)
                {
                    x = _collX.bbox_right + (x - bbox_left);
                    state = "IDLE"
                }
                velH = 0;
            }
            x += velH;
            
            //MOVIMENTAÇÂO E COLISÃO VERTICAL (Pixel Perfect)
            var _collY = instance_place(x, y +velV, global.listSolidColliders);
            if (_collY)
            {
                //Considerando a origem no bottom_center do player
                //Cima para baixo
                if (velV > 0)
                {
                    y = _collY.bbox_top + (y - bbox_bottom);
                    state = "IDLE"
                }
                //Baixo para cima
                else if (velV < 0)
                {
                    y = _collY.bbox_bottom + (y - bbox_top);
                    state = "IDLE"
                }
                velV = 0;
            }
            y += velV
            #endregion
            */
            
            #region END STEP
            //MOVIMENTAÇÂO E COLISÃO HORIZONTAL (Pixel Perfect)
            var _tlSize = 16;
            
            #region OBJETO
            var _collX = instance_place(x +velH, y, global.listSolidColliders);
            if (_collX)
            {
                //Esquerda para direita
                if (velH > 0)
                {
                    x = _collX.bbox_left + (x -bbox_right);
                    //screenShake(1)
                }
                //Direita para esquerda
                else if (velH < 0)
                {
                    x = _collX.bbox_right + (x -bbox_left);
                    //screenShake(1)
                }
                velH = 0;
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
            
            x += velH;
            
            //MOVIMENTAÇÂO E COLISÃO VERTICAL (Pixel Perfect)
            #region OBJETO
            var _collY = instance_place(x, y +velV, global.listSolidColliders);
            if (_collY)
            {
                //Considerando a origem no bottom_center do player
                //Cima para baixo
                if (velV > 0)
                {
                    y = _collY.bbox_top + (y -bbox_bottom);
                    //screenShake(1)
                }
                //Baixo para cima
                else if (velV < 0)
                {
                    y = _collY.bbox_bottom + (y -bbox_top);
                    //screenShake(1)
                }
                velV = 0;
            }            
            #endregion
            
            #region TILEMAP
            var _tlDirY   = (velV > 0) ? bbox_bottom +velV : bbox_top +velV;
            
            var _tlBottom = tilemap_get_at_pixel(global.tlId, bbox_left, _tlDirY);
            var _tlTop    = tilemap_get_at_pixel(global.tlId, bbox_right -1, _tlDirY);
            
            if (_tlBottom or _tlTop)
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
            #endregion
            
            y += velV;
            
            depthCorrection();
            #endregion
        }
    }
}