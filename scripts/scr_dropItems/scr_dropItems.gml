///@description Cria um efeito de explosão de objetos.

///@param {Real}           _qtMin    Quantidade minima dropada
///@param {Real}           _qtMax    Quantidade maxima dropada
///@param {Asset.GMObject} _itemType Item que vai dropar

function gfDropItems(_qtMin =2, _qtMax =4, _itemType)
{
    //Quantidade aleatoria
    var _itemsQt = irandom_range(_qtMin, _qtMax);
    
    repeat (_itemsQt)
    {
        checkLayer("ins_particle", depth -1000)
        
        //Criando o item
        var _item = instance_create_layer(x,y, "ins_particle", _itemType);
        with (_item) //Propriedades/Configurações que roda individualmente para cada instancia na criação
        {
            //Velocidade
            speed = random_range(1, 2);
            //Direção
            direction = irandom(359);
            image_angle = direction;
        }
    }
}