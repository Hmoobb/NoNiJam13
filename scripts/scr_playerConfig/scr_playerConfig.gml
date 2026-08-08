//Configuração de globais
global.playerVelX = 2.5;
global.playerVelY = 2.5;

//Diferentes tipos de logica aplicada ao player
enum playerLogicMode
{
    TOPDOWN,
    PLATFORM,
    GRIDSHIFT
}

///@description Create do player.

///@param {Enum.PlayerLogicMode} _logic Define qual logica o player irá usar para se comportar.
function playerCreateLogic(_logic)
{
    #region LOGICA DE MODO
    switch (_logic)
    {
        //Modo topdown
        case playerLogicMode.TOPDOWN:
            step   = new playerStepTopdown(id);
            create = new playerCreateTopdown(id);
        break
        //Modo plataforma
        case playerLogicMode.PLATFORM:
            step   = new playerStepPlatform(id);
            create = new playerCreatePlatform(id);
        break
        //Modo gridshift
        case playerLogicMode.GRIDSHIFT:
            step   = new playerStepGridshift(id);
            create = new playerCreateGridshift(id);
        break;
    }
    #endregion
}