//Pode personalizar a estrutura no create de cada instancia individualmente.

///@description Estrutura base de dados para criar dialogo.
///@description Cada retrato tem que está no mesmo indice do texto representado.
dialogue = 
{
    text     :
    [
        "Player",
        "Npc",
        "Player"
    ],
    //           dialogo 1  dialogo 2  dialogo 3
    //portrait : ["spr_01", "spr_02", "spr_01"]
    portrait : [spr_portraitPlayer, spr_portraitNpc, spr_portraitPlayer],
    txtVel   : .3
}

player = noone;
alt  = sprite_height;
larg = sprite_width;
margim = 5;