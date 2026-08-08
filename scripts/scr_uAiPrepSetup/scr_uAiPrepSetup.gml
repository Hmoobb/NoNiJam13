global.qtSlotBonus = 0;
global.qtSlot = 9;

global.playerActions = array_create(global.qtSlot, "waiting");

///@description Cria a linha de slots centralizada na room, horizontal.
function ui_prep_spawn_slots()
{
    with (obj_uAiSlot) { instance_destroy(); }
    
    if (instance_exists(obj_uAiLevelPreview))
    {
        with (obj_uAiPrepManager)
        {
            if (instance_exists(obj_uAiLevelPreview))
            {
                var _totalW  = (global.qtSlot -1) *slotSpacing;
                var _centerX = obj_uAiLevelPreview.panelX +obj_uAiLevelPreview.panelW /2;
                var _startX  = _centerX -_totalW /2;
                var _y       = obj_uAiLevelPreview.topY -50;
                
                for (var _i = 0; _i < global.qtSlot; _i++)
                {
                    var _sx   = _startX +_i *slotSpacing;
                    var _slot = instance_create_layer(_sx, _y, layer, obj_uAiSlot);
                    _slot.slotIndex  = _i;
                    _slot.occupiedId = global.playerActions[_i];
                    array_push(slotList, _slot);
                }
            }
        }
    }
}

///@description Cria os ícones de ação disponíveis (fileira perto da base).
function ui_prep_spawn_palette()
{
    with (obj_uAiActionIcon) { instance_destroy(); }
    
    if (instance_exists(obj_uAiLevelPreview))
    {
        with (obj_uAiPrepManager)
        {
            var _spacingY = 56;
            var _rightX   = obj_uAiLevelPreview.rightX;
            var _leftX    = obj_uAiLevelPreview.leftX;
            var _topY     = obj_uAiLevelPreview.topY;
            
            var _rightCount = 0;
            var _leftCount  = 0;
            
            for (var _i = 0; _i < array_length(global.actionPlayerOrder); _i++)
            {
                var _id   = global.actionPlayerOrder[_i];
                var _data = global.actionPlayerCatalog[$ _id];
                
                var _x, _y;
                if (_data.category == "movement")
                {
                    //Outros
                    _x = _leftX;
                    _y = _topY +_leftCount *_spacingY;
                    _leftCount++;
                }
                else
                {
                    //Itens de movimento
                    _x = _rightX;
                    _y = _topY +_rightCount *_spacingY;
                    _rightCount++;
                }
                
                var _icon = instance_create_layer(_x, _y, layer, obj_uAiActionIcon);
                _icon.actionId = _id;
            } 
        }
    }
}

///@description Contador de wave (draw gui)
function ui_create_wave_count()
{
    draw_set_font(fnt_pixelArial);
    draw_set_halign(1);
    draw_set_valign(1);
    
    var _x   = guiW/2 *.2;
    var _y   = + guiH *.9;
    var _txt = "Onda: " +string(global.currentLevel +1)+ " / 11";
    
    //Outline
    var _scale = .2;
    var _sep   = 2; 
    
    //4 Direção
    draw_set_colour(c_black);
    draw_text_transformed(_x -_sep, _y,        _txt, _scale, _scale, 0); //Esquerda
    draw_text_transformed(_x +_sep, _y,        _txt, _scale, _scale, 0); //Direita
    draw_text_transformed(_x,        _y -_sep, _txt, _scale, _scale, 0); //Cima
    draw_text_transformed(_x,        _y +_sep, _txt, _scale, _scale, 0); //Baixo
    draw_set_colour(c_white);
    
    //texto
    draw_text_transformed(_x, _y, _txt, _scale, _scale, 0);
    
    draw_set_font(-1);
    draw_set_halign(-1);
    draw_set_valign(-1);
}











