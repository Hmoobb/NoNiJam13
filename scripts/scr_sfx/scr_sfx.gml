//--------------------------------------------------------------//

///@description Cria uma variação sonora para seu som.

///@param {Asset.GMSound} _sound Som que irá tocar.
///@param {Real}          _offset Define o o momennto que vai começar a tocar.
///@param {Real}          _gain   Define o volume do som.
///@param {Real}          _pitch  Define o quão agudo ou grave o som pode ser.

//Variação sonora
function gfSfxEffect(_sound, _offset = 0, _gain = 1, _pitch = .1)
{
    //Deixa variado o efeito sonoro
    var _randomPitch = random_range(1- _pitch, 1+ _pitch)
    //Toca o efeito sonoro
    audio_play_sound(_sound, 0, 0, _gain, _offset, _randomPitch)
}