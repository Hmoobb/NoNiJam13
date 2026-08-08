/*
#region CONTROLE DE FIM DE ANIMAÇÂO
global.broadCastMessage = event_data[? "message"];
switch (global.broadCastMessage)
{
//---------------ATTACK---------------//
    
    #region ATAQUE ANIMATION END
    case "animEndPlayerAttackRight": //RIGHT
        
        damageExit01(obj_damagePlayer00);
        
        //TROCA ESTADO
        state = stateIdle;
    break;
    case "animEndPlayerAttackLeft": //Left
        
        damageExit01(obj_damagePlayer00);
        
        //TROCA ESTADO
        state = stateIdle;
    break;
    case "animEndPlayerAttackUp": //Up
        
        damageExit01(obj_damagePlayer00);
        
        //TROCA ESTADO
        state = stateIdle;
    break;
    case "animEndPlayerAttackDown": //Down
        
        damageExit01(obj_damagePlayer00);
        
        //TROCA ESTADO
        state = stateIdle;
    break;
    #endregion
    
//---------------DEFENSE---------------//
    
    #region DEFENSE ANIMATION END
    case "animEndPlayerDefenseRight": //Right
        
        //TROCA ESTAOD
        state = stateIdle;
    break;
    case "animEndPlayerDefenseLeft": //Left
        
        //TROCA ESTADO
        state = stateIdle;
    break;
    
    case "animEndPlayerDefenseUp": //Up
        
        //TROCA ESTADO
        state = stateIdle;
    break;
    case "animEndPlayerDefenseDown": //Down
        
        //TROCA ESTADO
        state = stateIdle;
    break;
    #endregion
    
//---------------DASH---------------//
    
    #region DASH ANIMATION END
    case "animEndPlayerDashRight": //Right
        
        //TROCA ESTAOD
        state = stateIdle;
    break;
    case "animEndPlayerDashLeft": //Left
        
        //TROCA ESTADO
        state = stateIdle;
    break;
    case "animEndPlayerDashUp": //Up
        
        //TROCA ESTADO
        state = stateIdle;
    break;
    case "animEndPlayerDashDown": //Down
        
        //TROCA ESTADO
        state = stateIdle;
    break;
    #endregion
}
#endregion
*/