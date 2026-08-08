//TODO fazer a ação executar depois da animação acabar

//Inicia o menu
menu = [];

//-------------------BOTÕES-------------------//

menu[0] = {label : "JOGAR",    action : function()
{
    room_goto(rm_rm);
}};

/*
menu[1] = {label : "CONFIG", action : function()
{
    menuGoto(obj_menuConfig, obj_menu00Manager)
}};
*/

/*
menu[1] = {label : "CREDITOS", action : function()
{
    menuGoto(obj_menuCreditos, obj_menu00Manager)
}};
*/

menu[1] = {label : "SAIR",     action : function()
{
    game_end();
}};

//--------------------------------------------//
//Quantidade
qtd  = array_length(menu);

//Posição da seleção inicial
ind = 0;
//Posição espacial inicial
pos = ind;

//CONNFIGURAÇÕES DA IMAGEM
//Sprite
spr = spr_buttom00;
//Tamanhos padrões
sprW = sprite_get_width (spr);
sprH = sprite_get_height(spr);
//Valores finais
sprW1 = sprW;
sprH1 = sprH;
//Valores atuais
sprW2 = sprW1;
sprH2 = sprH1;
//Valores sem seleção
sprW3 = sprW1*2;
sprH3 = sprH1*2;

//CONFIGURAÇÕES DO TEXTO
//Valor padrão
txtW1 = 1;
txtH1 = 1;

//Valor atual
txtW2 = txtW1;
txtH2 = txtH1;

//Angulo
txtAngle  = 0;