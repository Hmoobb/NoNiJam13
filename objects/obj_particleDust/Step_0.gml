////Atribuindo velocidade
//x += velH
//y += velV

#region DIFERENTES CONFIGURAÇÂO DEPENDENDO DO TIPO DA PARTICULA

//------------------ OPÇÃO 1 ------------------//
//Velocidade individual
var _defaultVel = lifeTimer / lifeDelay
velH = _defaultVel * defaultVelH * _defaultVel
velV = _defaultVel * defaultVelV * _defaultVel

//Diminuindo a transparencia
image_alpha = _defaultVel

//Transição de cor
var _colorTransition = merge_colour(c_white, defaultColor, _defaultVel)
//Coloração
image_blend = _colorTransition
//Tamaho aleatorio
image_xscale = _defaultVel * defaultScale
image_yscale = image_xscale

//Diminuindo o timer
lifeTimer --;
//Destruindo
if (lifeTimer <= 0  ){instance_destroy()}

//------------------ OPÇÃO 2 ------------------//
////Diminuindo a velocidade
//velH *= .96
//velV *= .96
//
////Diminuinndo a transparencia
//image_alpha -= .05
////Destruindo
//if (image_alpha <= 0){instance_destroy()}
#endregion