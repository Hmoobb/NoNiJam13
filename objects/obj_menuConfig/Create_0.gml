//TODO Organizar configurações

//Inicia o menu
menu = [];

menu[0] = {label : "HMOOB", action : function(){show_debug_message("Hmoob")}};

//Quantidade
qtd  = array_length(menu);

//Posição da seleção inicial
ind = 0;
//Posição espacial inicial
pos = ind;

//CONNFIGURAÇÕES DA BORDA
//Sprite
spr = spr_buttom00;
//Tamanhos padrões
sprW = sprite_get_width (spr);
sprH = sprite_get_height(spr);

//Valores finais
sprW1 = sprW; //larg_fim
sprH1 = sprH; //alt_fim

//Valores atuais
sprW2 = sprW1; //larg
sprH2 = sprH1; //alt

//Valores sem seleção
sprW3 = sprW1*2; //larg_ini
sprH3 = sprH1*2; //alt_ini

//Configurações do texto
//Valor padrão
txtW1 = 1;
txtH1 = 1;

//Valor atual
txtW2 = txtW1;
txtH2 = txtH1;

txtAngle  = 0;