camMode = "free";

//posição atual (o que a câmera realmente mostra)
camX = room_width  /2;
camY = room_height /2;

//alvo (pra onde ela tá indo)
zoomTargetX = camX;
zoomTargetY = camY;

zoom       = 1;
zoomTarget = 1;

lerpSpeed = 0.1; //suavização de movimento
zoomSpeed = 0.1; //suavização de zoom

//limites do modo livre (não deixa a câmera sair da room)
freeMargin = 10;

//view base
viewW = 640;
viewH = 360;

camId = camera_create();
camera_set_view_size(camId, viewW, viewH);
view_camera[0] = camId;

deadZoneRadius = 90;