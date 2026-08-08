///Create Platorm
///@param {Asset.GMObject} _owner Quem recebera a logica.
function playerCreatePlatform(_owner) constructor 
{
    owner = _owner;
    
    function createApply()
    {
        with (owner)
        {
            #region VARIAVEIS PADRÕES
            velH    = 0;
            maxVelH = global.playerVelX;
            velV    = 0;
            maxVelV = global.playerVelY;
            
            imageAngle = image_angle;
            
            //Colisão por tile
            var _layerId   = layer_get_id("tl_solidCollision");
            global.tlId    = layer_tilemap_get_id(_layerId);
            #endregion
            
            #region VARIAVEIS PLATFORM
            //Aceleração
            accelDefault = .25;
            accelBuff    = accelDefault;
            
            //Npc do dialogo
            dialogueNpc = noone;
            
            //Direção da sprite
            face = 3;
            #endregion
            
            playerControlInputs = function()
            {
                #region ESTADOS QUE NÃO CONTROLA
                if (state == stateDialogue) return;
                if (state == dialogue)      return;
                if (state == stateAttack)   return;
                #endregion
                
                #region INPUTS MAP
                right = keyboard_set_map(ord("D"), vk_right);
                left  = keyboard_set_map(ord("A"),  vk_left);
                //up    = keyboard_set_map(ord("W"),    vk_up);
                //down  = keyboard_set_map(ord("S"),  vk_down);
                #endregion
                  
                #region INPUTS
                right = keyboard_check(vk_right);
                left  = keyboard_check( vk_left);
                //up    = keyboard_check(   vk_up);
                //down  = keyboard_check( vk_down);
                #endregion
                
                #region DIREÇÕES DO SPRITE
                if (right) face = 0; 
                if (left ) face = 2;
                //if (up   ) face = 1;
                //if (down ) face = 3;
                #endregion
            }
        }
    }
}