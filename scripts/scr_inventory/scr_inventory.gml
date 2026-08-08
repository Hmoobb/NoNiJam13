///@description Cria armas.
///@param {_spr} _spr Define qual é o sprite da arma.
///@param {_nam} _nam Define o nome da arma.
///@param {_des} _des Define a descrição da arma.
///@param {_dam} _dam Define o dano da arma.
///@param {_vel} _vel Define a velocidade da arma.
function weaponCreate(_spr, _nam, _des, _dam, _vel) constructor
{
    
    spr = _spr;
    nam = _nam;
    des = _des;
    dam = _dam;
    vel = _vel;
    
    //Equipa o item
    itemEquip = function()
    {
        global.itemEquip = global.weapons[| myId];
    }
    
    //Pegando o item dropado
    itemGet = function()
    {
        //Verificando se tem slot vazio no inventario
        var _lins = ds_grid_height(global.inventory);
        var _cols = ds_grid_width (global.inventory);
        for (var i = 0; i < _lins; i++)
        {
            for (var j = 0; j < _cols; j++)
            {
                var _cur = global.inventory[# i, j];
                if (!_cur)
                {
                    //Adiciona no slot vazio
                    global.inventory[# i, j] = global.weapons[| myId];
                    
                    //Guardou item
                    return true;
                }
            }
        }
        //Não guardou item
        return false;
    }
    
    //Cria o id pra qual sprite usar do conjunto.
    static _qtWeapon = 0;
    myId = _qtWeapon++;
}

//Criando a identificação individual de cada arma
enum weapons
{
    hammerBallonBlue,
    hammerBallonPink
}
//Lista de armas
global.weapons = ds_list_create();

//Equipamento do player
global.itemEquip = noone;

//Criando cada arma
var _hammerBallonBlue = new weaponCreate(spr_hammerBallon, "Thor Azulzinha", "Marretada do tor azulzinha bem legal", 1, 22);
var _hammerBallonPink = new weaponCreate(spr_hammerBallon, "Thor Rosinhaaa", "Marretada do tor rosinha top de mais", 2, 22);

//Adiciona as armas na lista de armas
ds_list_add(global.weapons, _hammerBallonBlue, _hammerBallonPink);