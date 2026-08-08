///Create topdown
///@param {Asset.GMObject} _owner Quem recebera a logica.
function playerCreateTopdown(_owner) constructor
{
    owner = _owner;
    
    //@description (Imagine que esse é o create do player)
    createApply = function()
    {
        with (owner)
        {
            #region VARIAVEIS PADRÕES
            velH    = 0;
            maxVelH = global.playerVelX;
            velV    = 0;
            maxVelV = global.playerVelY;
            
            //Variaveis de variaveis
            imageAngle = image_angle
            
            //Colisão por tile
            var _layerId   = layer_get_id("tl_solidCollision");
            global.tlId    = layer_tilemap_get_id(_layerId);
            #endregion
            
            #region VARIAVEIS DE CONTORLE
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
                up    = keyboard_set_map(ord("W"),    vk_up);
                down  = keyboard_set_map(ord("S"),  vk_down);
                #endregion
                
                #region INPUTS CHECK
                right = keyboard_check(vk_right);
                left  = keyboard_check( vk_left);
                up    = keyboard_check(   vk_up);
                down  = keyboard_check( vk_down);
                #endregion
                
                #region DIREÇÕES DO SPRITE
                if (right) face = 0; 
                if (left ) face = 2;
                if (up   ) face = 1;
                if (down ) face = 3;
                #endregion
            }
            
            ///@description Altera o sprite de acordo com a direção.
            
            ///@param {Asset.GMSprite} _sprRight Direita  ( 0 )
            ///@param {Asset.GMSprite} _sprLeft  Esquerda ( 2 )
            ///@param {Asset.GMSprite} _sprUp    Cima     ( 1 )
            ///@param {Asset.GMSprite} _sprDown  Baixo    ( 3 )
            
            playerChangeSprite = function(_sprRight, _sprLeft, _sprUp, _sprDown)
            {
                switch (face)
                {
                    case 0: sprite_index = _sprRight break;
                    case 2: sprite_index = _sprLeft  break;
                    case 1: sprite_index = _sprUp    break;
                    case 3: sprite_index = _sprDown  break;
                }
            }
            
            #region MAQUINA DE ESTADO
            state    = "IDLE";
            stateTxt = "IDLE";
            animManager = function(_imageSpeed = .3)
            {
                image_speed = _imageSpeed;
            }
            
            idle = function()
            {
                //TROCA ESTADO
                if (abs(velH) <= .1) and (abs(velV) <= .1)
                {
                    state = stateIdle;
                }
            }
            stateIdle = function()
            {
                stateTxt = "IDLE";
                
                playerChangeSprite
                (
                    spr_playerIdleRight ,
                    spr_playerIdleLeft  ,
                    spr_playerIdleUp    ,
                    spr_playerIdleDown  ,
                );
                
                //Parando a animação
                imageAngle = lerp(imageAngle, 0, .2);
                
                //TROCA ESTADO
                attack();
                defense();
                dash();
                walk();
            }
            
            walk = function()
            {
                //TROCA ESTADO
                if ((right xor left) or (up xor down))
                {
                    state = stateWalk;
                }
            }
            stateWalk = function()
            {
                stateTxt = "WALK";
                
                playerChangeSprite
                (
                    spr_playerWalkRight ,
                    spr_playerWalkLeft  ,
                    spr_playerWalkUp    ,
                    spr_playerWalkDown  ,
                );
                
                //Animação de andar
                var _vel = point_distance(0,0, velH, velV)
                imageAngle = cos(current_time/100)*_vel*5;
                
                //TROCA ESTADO
                attack();
                defense();
                dash();
                idle();
            }
            
            attack = function()
            {
                //Input
                var _inputAttack = keyboard_check_pressed(ord("J"));
                //TROCA ESTADO
                if (global.itemEquip and _inputAttack)
                {
                    state = stateAttack;
                }
            }
            stateAttack = function()
            {
                stateTxt = "ATTACK";
                
                playerChangeSprite
                (
                    spr_playerAttackRight ,
                    spr_playerAttackLeft  ,
                    spr_playerAttackUp    ,
                    spr_playerAttackDown  ,
                );
                animManager(.3);
                
                damageExecute01(obj_damagePlayer00);
                
                velH = 0;
                velV = 0;
            }
            
            defense = function()
            {
                //Input
                var _inputDefense = keyboard_check_pressed(ord("L"));
                //TROCA ESTADO
                if (_inputDefense)
                {
                    state = stateDefense;
                }
            }
            stateDefense = function()
            {
                stateTxt = "DEFENSE";
                
                playerChangeSprite
                (
                    spr_playerDefenseRight ,
                    spr_playerDefenseLeft  ,
                    spr_playerDefenseUp    ,
                    spr_playerAttackDown   ,
                );
                animManager(.3);
                
                velH = 0;
                velV = 0;
            }
            
            dash = function()
            {
                //Input
                var _inputDash = keyboard_check_pressed(ord("K"));
                //TROCA ESTADO
                if (_inputDash)
                {
                    state = stateDash;
                }
            }
            stateDash = function()
            {
                stateTxt = "DASH";
                
                playerChangeSprite
                (
                    spr_playerDashRight ,
                    spr_playerDashLeft  ,
                    spr_playerDashUp    ,
                    spr_playerDashDown  ,
                );
                animManager(.6);
                
                var _h = right - left;
                var _v = down  - up;
                var _dir     = point_direction(0,0, _h, _v);
                
                var _dashVel = 6;
                //Dash se movendo
                if ((right xor left) or (down xor up))
                {
                    velH = lengthdir_x(_dashVel, _dir);
                    velV = lengthdir_y(_dashVel, _dir);            
                }
                //Dash parado
                else
                {
                    velH = lengthdir_x(_dashVel, face*90);
                    velV = lengthdir_y(_dashVel, face*90);
                }
            }
            
            dialogue = function()
            {
                playerChangeSprite
                (
                    spr_playerWalkRight ,
                    spr_playerWalkLeft  ,
                    spr_playerWalkUp    ,
                    spr_playerWalkDown  ,
                );
                animManager(.3);
                
                velH = 0;
                velV = 0;
                
                if (instance_exists(obj_dialogue))
                {
                    var _x = dialogueNpc.x
                    var _y = dialogueNpc.y +sprite_height;
                    
                    if (x != _x)
                    {
                        velH = sign(_x - x);
                        x = round(x);
                        
                        face = velH < 0 ? 2 : 0;
                    }
                    else if (y != _y)
                    {
                        velV = sign(_y - y);
                        y = round(y);
                        
                        face = velV < 0 ? 1 : 3;
                    }
                    else
                    {
                        state = stateDialogue;
                        if (!instance_exists(obj_dialogueBox))
                        {
                            var _objDialogue = instance_create_depth(0,0,0, obj_dialogueBox);
                            _objDialogue.player = id;
                            with (dialogueNpc)
                            {
                                _objDialogue.dialogue = dialogue;
                            }
                        }
                    }
                }
            }
            stateDialogue = function()
            {
                stateTxt = "DIALOGUE"
                
                playerChangeSprite
                (
                    spr_playerIdleRight ,
                    spr_playerIdleLeft  ,
                    spr_playerIdleUp    ,
                    spr_playerIdleDown  ,
                );
                animManager(.3);
                face = 1;
                
                velH = 0;
                velV = 0;
            }
            
            damage = function()
            {
                //PlaceHolder
            }
            stateDamage = function()
            {
                //PlaceHolder
            }
            
            state = stateIdle;
            #endregion
        }
    }
}