global.pendingOutcome = ""; // "" / "victory" / "defeat"

///@description Confere se algum hostil chegou na linha de invasão ultima
function check_invasion_defeat()
{
    if (global.pendingOutcome != "") return; //já decidido, evita re-trigger
    
    for (var _i = 0; _i < array_length(global.entities); _i++)
    {
        var _e = global.entities[_i];
        if (!instance_exists(_e)) continue;
        
        var _typeData = global.entityTypeCatalog[$ _e.entityType];
        if (_typeData == undefined || !_typeData.hostile) continue;
        
        if (_e.gridY >= obj_gridManager.gridH -1)
        {
            global.pendingOutcome = "defeat";
            return;
        }
    }
}

///@description Confere se o player alcançou a linha de destino 0
function check_player_crossing_victory()
{
    if (global.pendingOutcome != "") return;
    
    for (var _i = 0; _i < array_length(global.entities); _i++)
    {
        var _e = global.entities[_i];
        
        if (!instance_exists(_e))      continue;
        if (_e.entityType != "player") continue;
        
        //Vitorio é nossa
        if (_e.gridY <= 0)
        {
            global.pendingOutcome = "victory";
            return;
        }
    }
}