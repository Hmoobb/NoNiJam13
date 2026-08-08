//Diminuido o tempo de vida
lifeTimer --;



//Diminuindo a transparencia
image_alpha = lifeTimer *.05;
//Perdendo velocidade
speed *= .9;



//Destruindo quando acabar o tempo de vida
if (lifeTimer < 0) instance_destroy();