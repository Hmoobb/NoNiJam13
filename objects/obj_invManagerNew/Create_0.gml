global.inventoryOpen = false;

global.inventory = ds_grid_create(4,4);
ds_grid_clear(global.inventory, 0);

//Adicionando as armas
global.inventory[# 0, 0] = global.weapons[| weapons.hammerBallonBlue];
global.inventory[# 1, 0] = global.weapons[| weapons.hammerBallonPink];


invBgDraw = function()
{
    //Background
    draw_set_alpha(.5);
    
    draw_rectangle_colour(guiW*2, guiH*2, 0,0, 0, c_black, c_black, c_black, c_black);
    
    draw_set_alpha(1);
    
    //Define o efeito
    var _blur = fx_create("_filter_linear_blur");
    
    //Mudando configuração
    fx_set_parameter(_blur, "g_LinearBlurVector",[2,2]);
    
    //Checagem de layer
    checkLayer("ins_effect", -10000);
    //Aplica o efeito
    layer_set_fx("ins_effect", _blur);
}

drawInventory = function()
{
    static __itemMouse = 0;
    
    //Posição da célula
    static __cellX     = 0;
    static __cellY     = 0;
    
    //Dimensões da tela
    var _guiW          = display_get_gui_width ();
    var _guiH          = display_get_gui_height();
    //Dimensões do background
    var _sprW          = sprite_get_width (spr_invBg);
    var _sprH          = sprite_get_height(spr_invBg);
    
    //Posição do inv
    var _invW          = _guiW *.5;
    var _invH          = _guiH *.5;
    //Posição final do inv
    var _invX          = _guiW/2 -_invW/2;
    var _invY          = _guiH/2 -_invH/2;
    //Espaçamento/Borda
    var _margX         = _invW *.02;
    var _margY         = _invH *.02;
    
    //Posição dos slots
    var _itemX         = _invX +_margX;
    var _itemY         = _invY +_margY;
    //Tamanho do inv dos slots
    var _itemW         = _invW *.7 - _margX;
    var _itemH         = _invH  - _margY *2;
    
    //Posição da descrição
    var _descX         = _itemX +_itemW +_margX;
    var _descY         = _itemY;
    
    //Tamanho do quadrado da descrição
    var _descW         = _invW *.3 -_margX *2;
    var _descH         = _itemH;
    
    //Desenhando o slot
    var _lins          = ds_grid_width (global.inventory);
    var _cols          = ds_grid_height(global.inventory);
    //Espaçamento entre grid
    var _gridMargX     = _itemW *.02;
    var _gridMargY     = _itemH *.02;
    //Tamanho dos slots
    var _gridW         = (_itemW - _lins * _gridMargX) div _lins;
    var _gridH         = (_itemH - _cols * _gridMargY) div _cols;
    
    //Posição do mouse
    var _mouseX        = device_mouse_x_to_gui(0);
    var _mouseY        = device_mouse_y_to_gui(0);
    //Garante sempre uma seleção dentro do inv (Mesmo com o mouse fora)
    var _mouseIn       = _mouseX == clamp(_mouseX, _itemX, _itemX +_itemW) and _mouseY == clamp(_mouseY, _itemY, _itemY +_itemH)
    
    if (_mouseIn) //Mouse dentro do inventario
    {
        var _selItem = global.inventory[# __cellX, __cellY];
        //Equipa
        if (mouse_check_button_released(mb_right))
        {
            if (_selItem)
            {
                _selItem.itemEquip();
            }
        }
        
        //Troca posição do item
        if (mouse_check_button_released(mb_left))
        {
            __itemMouse = changeItem(__cellX, __cellY, __itemMouse);
        }
    }
    else //Mouse fora do inventario
    {
    	if (__itemMouse)
        {
            if (mouse_check_button_released(mb_left))
            {
                var _qtdWeapon = weaponCount(global.itemEquip);
                //Checagem de layer
                checkLayer("ins_items", depth+1);
                //Tirando o item do inventario
                if (__itemMouse != global.itemEquip or _qtdWeapon > 0)
                {
                    var _newItem = instance_create_layer(mouse_x,mouse_y, "ins_items", obj_item00);
                    
                    _newItem.variableItem = __itemMouse;
                    //Tira o item do mouse
                    __itemMouse = 0;
                }
            }
        }
    }
    
    //Desenhando o slot de item equipado
    //Posição
    var _itemEquipX = _invX +_invW -_invW*1 +_margX;
    var _itemEquipY = _invY -_gridH;
    
    //Desenhando o slot
    draw_sprite_stretched(spr_invSlot01, 0, _itemEquipX, _itemEquipY, _gridW, _gridH);
    //Desenhando a arma equipada
    if (global.itemEquip)
    {
        //Tamanho
        var _itemEquipW = _gridW *.5;
        var _itemEquipH = _gridH *.5;
        
        draw_sprite_stretched(global.itemEquip.spr, global.itemEquip.myId, _itemEquipX + _itemEquipW/2, _itemEquipY +_itemEquipH/2, _itemEquipW, _itemEquipH);
    }
    
    //Desenhando o inv (Background)
    draw_sprite_stretched(spr_invBg,0, (_invX),(_invY), (_invW),(_invH));
    for (var i = 0; i < _lins; i++)
    {
        for (var j = 0; j < _cols; j++)
        {
            //Posição do mouse
            if (_mouseIn)
            {
                __cellX = (_mouseX -_itemX - (_gridMargX * i)) div _gridW;
                __cellY = (_mouseY -_itemY - (_gridMargY * j)) div _gridH;                
            }
            
            //Travando a seleção de slot dentro do inv
            __cellX = clamp(__cellX, 0, _lins-1);
            __cellY = clamp(__cellY, 0, _cols-1);
            
            var _x1 = _itemX +_gridW *i +(_gridMargX *i); //+_margX;
            var _y1 = _itemY +_gridH *j +(_gridMargY *j); //+ _margY;
            
            var _cell = (__cellX == i and __cellY == j);
            
            //Desenha os slots
            draw_sprite_stretched(spr_invSlot01, _cell, _x1, _y1, _gridW, _gridH);
            
            //Desenha o icone
            var _itemCur = findItem(i, j);
            if (_itemCur)
            {
                var _curItemW = _gridW *.5;
                var _curItemH = _gridH *.5;
                var _curItemX = _x1 + _curItemW *.5;
                var _curItemY = _y1 + _curItemH *.5;
                
                draw_sprite_stretched(_itemCur.spr, _itemCur.myId, _curItemX, _curItemY, _curItemW, _curItemH);
            }
            
            //DESENHA DESCRIÇÃO
            var _cellCur = findItem(__cellX, __cellY);
            //Quando tem algum item selecionado
            if (_cellCur)
            {
                //Desenha o sprite da descrição
                //Tamanhos
                var _cellCurSprSizeW = sprite_get_width(_cellCur.spr);
                var _cellCurW        = _gridW *.5;
                var _cellCurH        = _gridH *.5;
                //Posição
                var _cellCurX        = _descX + _descW /2;
                var _cellCurY        = _descY +_cellCurH;
                //Efeito
                var _effectX         = cos(get_timer()/1000000);
                var _effectY         = 1//sin(get_timer()/1000000);
                
                var _cellCurScale    = _cellCurW /_cellCurSprSizeW;
                
                //draw_sprite_stretched(_cellCur.spr, _cellCur.myId, _cellCurX, _cellCurY, _cellCurW *_effectX, _cellCurH);
                
                draw_sprite_ext(_cellCur.spr, _cellCur.myId, _cellCurX, _cellCurY, _cellCurScale *_effectX, _cellCurScale *_effectY, 0, c_white, 1);
                
                draw_set_font(fnt_inv);
                draw_set_halign(1);
                 
                //Desenha o texto da descrição
                var _sep = string_height("I");
                
                draw_text_ext_transformed(_cellCurX, _cellCurY +_cellCurH, _cellCur.des, _sep, _descW *10, .1, .1, 0);
                
                draw_set_halign(-1);
                draw_set_font(-1);
            }
        }
    }
    
    //Desenhando o item no mouse
    if (__itemMouse)
    {
        draw_sprite_stretched(__itemMouse.spr, __itemMouse.myId, _mouseX, _mouseY, _gridW /2, _gridH /2);
    }
    
    #region DEBUG
    //Slots de itens
    draw_rectangle((_itemX), (_itemY), (_itemX + _itemW), (_itemY + _itemH), true);
    
    //Informações
    draw_rectangle((_descX), (_descY), (_descX + _descW), (_descY + _descH), true);
    #endregion
}

findItem = function(_x, _y)
{
    return global.inventory[# _x, _y];
}

changeItem = function(_x, _y, _item)
{
    //Pega o item
    var _itemStored = global.inventory[# _x, _y];
    
    //Coloca o item
    global.inventory[# _x, _y] = _item;
    
    return _itemStored;
}

weaponCount = function(_weapon)
{
    var _qtd = 0;
    for (var i = 0; i < ds_grid_width(global.inventory); i++)
    {
        for (var j = 0; j < ds_grid_height(global.inventory); j++)
        {
            if (global.inventory[# i, j] == _weapon)
            {
                _qtd++;
            }
        }
    }
    return _qtd;
}