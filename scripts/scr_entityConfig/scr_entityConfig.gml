//Configuração de globais
//global.entityVelX = 1.5;
//global.entityVelY = 1.5;

//Diferentes tipos de logica aplicada à entidade
enum entityLogicMode
{
    TOPDOWN,
    PLATFORM,
    GRIDSHIFT,
}

///Variaveis inicias padrões
///@param {_logic} _logic Define qual logica a entidade irá usar para se comportar.
function entityCreateLogic(_logic)
{
    switch (_logic)
    {
        //Modo topdown
        case entityLogicMode.TOPDOWN:
            create = new entityCreateTopdown(id);
            step   = new entityStepTopdown(id);
        break
        //Modo plataforma
        case entityLogicMode.PLATFORM:
            create = new entityCreatePlatform(id);
            step   = new entityStepPlatform(id);
        break
        //Modo gridshift
        case entityLogicMode.GRIDSHIFT:
            create = new entityCreateGridshift(id);
            step   = new entityStepGridshift(id);
        break
    }
}