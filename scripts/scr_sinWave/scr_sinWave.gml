///@description Sinwave esse valor oscila entre valores. Criando efeito de onda.

///@param {Real} _size      Define o quão alto e baixo o valor vai ser.
///@param {Real} _frequence Define o quão rapido ele oscila entre o _size.

function gfSinwave(_size = 2, _frequence = 2)
{
    //Sinwave
    var _sinWave = _size * sin(_frequence * current_time/1000);
    y = lerp(y, y+_sinWave, .1);
}

//TODO não tá funcionando depois eu zoio