global.actionPlayerCatalog =
{
    //MOVIMENTAÇÃO
    moveRight : {name: "Mover para direita", category: "movement", icon: spr_actionIconMoveRight, execute: function(_e)
    {
        _e.facing = "right";
        var _gx = _e.gridX +1;
        var _gy = _e.gridY;
        
        if (grid_can_move_to(_e, _gx, _gy))
        {
            grid_set(_e.gridX, _e.gridY, noone); //libera célula antiga
            _e.gridX = _gx;
            grid_set(_gx, _gy, _e.id);           //ocupa célula nova
            
            var _pos = grid_to_room(_gx, _gy);
            _e.x = _pos[0];
            _e.y = _pos[1];
        }
    }},
    moveTop : {name: "Mover para cima", category: "movement", icon: spr_actionIconMoveTop, execute: function(_e)
    {
        _e.facing = "top";
        var _gx = _e.gridX;
        var _gy = _e.gridY -1;
        
        if (grid_can_move_to(_e, _gx, _gy))
        {
            grid_set(_e.gridX, _e.gridY, noone); //libera célula antiga
            _e.gridY = _gy;
            grid_set(_gx, _gy, _e.id);           //ocupa célula nova
            
            var _pos = grid_to_room(_gx, _gy);
            _e.x = _pos[0];
            _e.y = _pos[1];
        }
    }},
    moveLeft : {name: "Mover para esquerda", category: "movement", icon: spr_actionIconMoveLeft, execute: function(_e)
    {
        _e.facing = "left";
        var _gx = _e.gridX -1;
        var _gy = _e.gridY;
        
        if (grid_can_move_to(_e, _gx, _gy))
        {
            grid_set(_e.gridX, _e.gridY, noone); //libera célula antiga
            _e.gridX = _gx;
            grid_set(_gx, _gy, _e.id);           //ocupa célula nova
            
            var _pos = grid_to_room(_gx, _gy);
            _e.x = _pos[0];
            _e.y = _pos[1];
        }
    }},
    moveBottom : {name: "Mover para baixo", category: "movement", icon: spr_actionIconMoveBottom, execute: function(_e)
    {
        _e.facing = "bottom";
        var _gx = _e.gridX;
        var _gy = _e.gridY +1;
        
        if (grid_can_move_to(_e, _gx, _gy))
        {
            grid_set(_e.gridX, _e.gridY, noone); //libera célula antiga
            _e.gridY = _gy;
            grid_set(_gx, _gy, _e.id);           //ocupa célula nova
            
            var _pos = grid_to_room(_gx, _gy);
            _e.x = _pos[0];
            _e.y = _pos[1];
        }
    }},
    
    dash:
    {
        name: "Investida", category: "movement", icon: spr_actionIconDash, range: 2,
        execute: function(_e)
        {
            var _dir      = facing_get_delta(_e.facing);
            var _startGx = _e.gridX;
            var _startGy = _e.gridY;
            var _finalGx = _e.gridX;
            var _finalGy = _e.gridY;
            
            //para na célula anterior à ocupada
            for (var _i = 1; _i <= self.range; _i++)
            {
                var _cx = _e.gridX +_dir.dx *_i;
                var _cy = _e.gridY +_dir.dy *_i;
                if (!grid_dash_check(_cx, _cy)) break;
                _finalGx = _cx;
                _finalGy = _cy;
            }
            
            if (_finalGx != _startGx || _finalGy != _startGy)
            {
                grid_set(_startGx, _startGy, noone); //libera célula antiga
                _e.gridX = _finalGx;
                _e.gridY = _finalGy;
                grid_set(_finalGx, _finalGy, _e.id); //ocupa célula final
                
                var _startPos = grid_to_room(_startGx, _startGy);
                var _endPos   = grid_to_room(_finalGx, _finalGy);
                
                gamefeel_on_dash_trail(_startPos[0], _startPos[1], _endPos[0], _endPos[1]);
                
                _e.x = _endPos[0];
                _e.y = _endPos[1];
            }
        }
    },
    
    //COMBATE
    tripleShot:
    {
        name   : "Tiro triplo", category: "attack", impactEffect: "shot", icon: spr_actionIconTripleShot,
        pattern: {forward: 4, backward: 0, radius: 0, stopAtFirstHit: false},
        execute: function(_e)
        {
            attack_execute_pattern(_e, self.pattern, self.impactEffect);
        }
    },
    
    //CONTROLE
    waiting   : {name: "Esperando", category: "control", icon: spr_actionIcon00, execute: function(_e) {}}
}
//Ordem fixa de exibição na organização de estrat
global.actionPlayerOrder =
[
    //MOVIMENTO
    "moveRight",
    "moveTop",
    "moveLeft",
    /*"moveBottom",*/
    "dash",
    
    //COMBATE
    "tripleShot"
    
    /*"waiting",*/
];

//AÇÕES QUE PODE FAZER (PERMISÕES)
//Ações que o player pode receber
global.playerAllowedActions =
[
    //MOVIMENTO
    "moveRight",
    "moveTop",
    "moveLeft",
    /*"moveBottom",*/
    "dash",
    
    //COMBATE
    "tripleShot",
    
    //CONTROLE
    "waiting"
];

//Ações que inimigos podem receber
global.enemyAllowedActions =
[
    //MOVIMENTO
    "moveRight",
    /*"moveTop",*/
    "moveLeft",
    "moveBottom",
    "dash",
    
    //COMBATE
    "tripleShot",
    
    //CONTROLE
    "waiting"
];