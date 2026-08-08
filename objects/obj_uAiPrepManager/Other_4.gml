var _level = global.levelCatalog[global.currentLevel];
global.qtSlot = (variable_struct_exists(_level, "qtSlot") ? _level.qtSlot : 9) + global.qtSlotBonus;

global.playerActionStock = variable_clone(_level.stock);

//desconta do estoque disponível o que já está alocado em global.playerActions
for (var _i = 0; _i < array_length(global.playerActions); _i++)
{
    var _action = global.playerActions[_i];
    if (_action != "waiting" && variable_struct_exists(global.playerActionStock, _action))
    {
        global.playerActionStock[$ _action] -= 1;
    }
}

//global.playerActionStock = variable_clone(_level.stock);
//
////garante que o array de ações tenha o tamanho certo (caso qtSlot mude entre níveis)
//if (array_length(global.playerActions) != global.qtSlot)
//{
    //global.playerActions = array_create(global.qtSlot, "waiting");
//}

ui_prep_spawn_slots();
ui_prep_spawn_palette();
tutorial_spawn_for_current_wave();