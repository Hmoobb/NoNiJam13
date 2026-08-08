///Create da entidade de topdown
///@param {Asset.GMObject} _owner Id da entidade que vai receber a logica.
function entityCreateTopdown(_owner) constructor
{
    owner = _owner;
    
    //@description (Imagine que esse é o create da entidade)
    createApply = function()
    {
        with (owner)
        {
            #region VARIAVEIS DE MOVIMENTO (PADRÕES)
            velH    = 0;
            maxVelH = variVelH;
            velV    = 0;
            maxVelV = variVelV;
            
            #endregion
            
            #region VARIAVEIS DE CONTROLE
            life    = variQtLife; //Vida atual
            maxLife = life; //Vida maxima
            immune  = false;  //Leva dano?
            //Timer para receber dano
            immuneTimer = variImmuneDelay;
            
            //Aceleração
            accelDefault = .1;
            accelBuff    = accelDefault;
            //Delay para andar
            stateDelay   = 120
            stateTimer   = stateDelay;
            
            //Posição para andar
            destX = xstart;
            destY = ystart;
            
            //Delay para atacar
            attackDelay = variAttackDelay;
            attackTimer = attackDelay;
            
            //Controles de knockback
            knockbackDir      =  0;
            knockbackForce    =  0;
            knockbackFriction =  0;
            stunTimer         =  0;
            
            //Timer para, parar de seguir
            giveUpDelay = 120;
            giveUpTimer = 0;
            #endregion
            
            #region MAQUINA DE ESTADO
            //Estado inicial
            stateTxt = "";
            state    = noone;
            
            idle = function()
            {
                //TROCA ESTADO
                if (stateTimer <= 0)
                {
                    //MUDA ESTADO
                    state = choose(stateIdle, stateIdle, stateWalk);
                    
                    //Reseta o timer
                    stateTimer = stateDelay;
                    //Reseta o ponto de destino
                    destX = circleSize;
                    destY = circleSize;
                }
            }
            stateIdle = function()
            {
                stateTxt = "IDLE";
                
                //Parando de se mover
                velH = lerp(velH, 0, accelBuff);
                velV = lerp(velV, 0, accelBuff);
                
                //Diminui o timer para trocar estado
                stateTimer--;
                
                damage();
                //TROCA ESTADO
                walk();
                perceive();
                decide();
            }
            
            walk = function()
            {
                //TROCA ESTADO
                if (stateTimer <= 0)
                {
                    //MUDA ESTADO
                    state = choose(stateWalk, stateWalk, stateIdle);
                    
                    //Reseta o timer
                    stateTimer = stateDelay;
                }
            }
            stateWalk = function()
            {
                stateTxt = "WALK";
                
                //Definindo ponto de destino
                var _dis = point_distance(x,y, destX,destY);
                if (velH == 0 or velV == 0 or _dis < 2)
                {
                    //Define direção aleatoria
                    //destX = random_range(-x, y +room_height);
                    //destY = random_range(-y, x  -room_width);
                    destX = random_range(x+room_width,  circleSize);
                    destY = random_range(y+room_height, circleSize);
                }
                //Movendo na direção definida
                var _dir = point_direction(x,y, destX, destY);
                velH = lerp(velH, lengthdir_x(maxVelH, _dir), accelBuff);
                velV = lerp(velV, lengthdir_y(maxVelV, _dir), accelBuff);
                
                //Diminui o timer para trocar estado
                stateTimer--;
                
                damage();
                //TROCA ESTADO
                idle();
                perceive();
                decide();
            }
            
            predatorHunt = function()
            {
                //Contador para desistir do alvo
                if (seenPreyTarget == noone)
                {
                    giveUpTimer++;
                    if (giveUpTimer >= giveUpDelay)
                    {
                        //MUDA ESTADO
                        state = choose(stateIdle, stateIdle, stateWalk);
                        preyTarget  = noone;
                        giveUpTimer = 0;
                    }
                }
                else
                {
                    //Ainda vendo a presa, reseta o timer de desistência
                    giveUpTimer = 0;
                }
            }
            statePredatorHunt = function()
            {
                stateTxt = "PREDATORHUNT"
                
                perceive();
                decide();
                predatorHunt();
                //Segue player
                if (preyTarget)
                {
                    destX = preyTarget.x;
                    destY = preyTarget.y;
                }
                
                //Movendo na direção do alvo
                var _dir =  point_direction(x,y, destX, destY);
                velH = lerp(velH, lengthdir_x(maxVelH, _dir), accelBuff);
                velV = lerp(velV, lengthdir_y(maxVelV, _dir), accelBuff);
                
                damage();
                //TROCA ESTADO
                if (!preyTarget)
                {
                    //MUDA ESTADO
                    state = stateWalk;
                    //Reseta o timer
                    stateTimer = stateDelay;
                }
            }
            
            #region ATAQUES
            
            attackExit = function()
            {
                //TROCA ESTADO
                var _dis = point_distance(x,y, destX, destY)
                //Bug caso ele n chegue no dest ele n troca o estado.
                if (_dis < 8)
                {
                    //MUDA ESTADO
                    state = stateFrozen;
                    //Reseta o timer
                    stateTimer = stateDelay;
                }
            }
            
            attack00 = function() //Transição para o ataque
            {
                //TROCA ESTADO
                velH = lerp(velH, 0, accelBuff);
                velV = lerp(velV, 0, accelBuff);
                
                //FEEDBACK VISUAL DO ATAQUE do ataque
                var _green = (attackTimer / attackDelay) *255;
                var _blue  = (attackDelay / attackTimer) *120;
                image_blend = make_colour_rgb(255, _green, _blue);
                
                attackTimer--;
                
                if (attackTimer <= 1)
                {
                    //MUDA O ESTADO
                    state = stateAttack00;
                    //Reseta o timer
                    attackTimer = attackDelay;
                }
            }
            stateAttack00 = function()
            {
                stateTxt = "ATTACK00";
                
                //Movendo na direção do alvo
                var _dir = point_direction(x,y, destX, destY);
                velH = lengthdir_x(maxVelH*5, _dir);
                velV = lengthdir_y(maxVelV*5, _dir);
                
                damage();
                //TROCA ESTADO
                attackExit();
            }
            
            attack01 = function() //Transição para o ataque
            { 
                //PlaceHolder
            }
            stateAttack01 = function()
            { 
                //PlaceHolder
            }
            #endregion
            
            frozen = function()
            {
                //PlaceHolder
            }
            stateFrozen = function()
            {
                stateTxt = "FROZEN";
                
                stateTimer--;
                velH = 0;
                velV = 0;
                
                //Reseta o feedback visual do ataque
                image_blend = noone;
                
                damage();
                //TROCA O ESTADO
                if(stateTimer <= 0)
                {
                    //MUDA ESTADO
                    state = statePredatorHunt;
                }
            }
            
            damage = function()
            {
                //Diminui o timer de vulnerabilidade
                if (immune)
                {
                    immuneTimer --;
                }
                
                //Deixa vulneravel
                if (immuneTimer <= 0)
                {
                    immune = false;
                    immuneTimer = variImmuneDelay;
                }
            }
            stateDamage = function()
            {
                stateTxt = "DAMAGE";
                
                //Aplica o knockback (se tiver)
                if (knockbackForce != 0)
                {
                    velH = lengthdir_x(knockbackForce, knockbackDir);
                    velV = lengthdir_y(knockbackForce, knockbackDir);
                    knockbackForce = 0; //aplica só nesse frame, o resto é inércia + atrito
                }
                //Parando
                velH = lerp(velH, 0, knockbackFriction);
                velV = lerp(velV, 0, knockbackFriction);
                
                if (!immune)
                {
                    //TODO separar Dano e Morte em Estados
                    //Dano
                    var _dam = global.itemEquip != noone ? global.itemEquip.dam : 0;
                    life -= _dam;
                    
                    //Morte morrida
                    if (life <= 0) instance_destroy();
                    
                    //Deixa imune
                    immune = true;
                    //Reseta o timer de vulnerabilidade
                    immuneTimer = variImmuneDelay;
                }
                
                //TROCA ESTADO
                stunTimer --;
                if (stunTimer <= 0)
                {
                    //MUDA ESTADO
                    state = stateIdle;
                }
            }
            
            state = stateIdle;
            #endregion
            
            #region METODOS DE CONTROLE
            
            ///@description Altera o sprite de acordo com a direção.
            
            ///@param {Asset.GMSprite} _sprRight Direita  ( 0 )
            ///@param {Asset.GMSprite} _sprLeft  Esquerda ( 2 )
            ///@param {Asset.GMSprite} _sprUp    Cima     ( 1 )
            ///@param {Asset.GMSprite} _sprDown  Baixo    ( 3 )
            
            entityChangeSprite = function(_sprRight, _sprUp, _sprLeft, _sprDown)
            {
                var _dir  = point_direction(0,0, velH, velV);
                var _face = _dir div 90;
                
                switch (_face)
                {
                    case 0: sprite_index = _sprRight; break;
                    case 1: sprite_index = _sprUp;    break;
                    case 2: sprite_index = _sprLeft;  break;
                    case 3: sprite_index = _sprDown;  break;
                }
            }
            
            
            #region COMPORTAMENTOS
            
            //Se pode seguir o alvo
            preyTarget     = noone;
            //Guarda o que a entidade viu
            seenPreyTarget = noone;
            //Lista de presas
            preyList       = variPreyList;
            
            //Campo de visão
            //Seguir
            circleSize  = variCircleSize;
            //Atacar
            attackRange = variAttackRange;
            
            ///@description Enxerga o mundo.
            perceive = function()
            {
                var _yOffset = sprite_get_height(global.maskCollisionEntity)/2;
                var _px = x;
                var _py = y -_yOffset;
                
                //Reseta alvo
                seenPreyTarget = noone;
                
                //Checagem  de alvo (escaneiador (escaneia a dor))
                var _found = collision_circle(_px, _py, circleSize, preyList, false, false);
                if (_found) seenPreyTarget = _found;
            }
            
            ///@description Decide o que fazer com base no que foi percebido em "perceive()".
            decide = function()
            {
                //Se eu tenho um alvo dentro do campo de visão
                if (seenPreyTarget != noone)
                {
                    //Troca estado
                    state  = statePredatorHunt;
                    //Define o alvo/Segue o alvo
                    preyTarget = seenPreyTarget;
                    
                    //TROCA PARA O ESTADO DE ATAQUE DEFINIDO
                    var _dis = point_distance(x, y, seenPreyTarget.x, seenPreyTarget.y);
                    if (_dis < attackRange)
                    {
                        state = attack00;
                        attackTimer = attackDelay;
                    }
                }
                //else //Troca estado caso não tiver mais alvo
                //{
                    //if (state == statePredatorHunt)
                    //{
                        ////Troca o estado
                        //state  = choose(stateIdle, stateIdle, stateWalk);
                        ////Reseta o target
                        //preyTarget = noone;
                    //}
                //}
            }
            #endregion
            
            #endregion
        }
    }
}