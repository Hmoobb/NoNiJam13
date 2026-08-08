//Configuração do zoom dinâmico durante reação em cadeia
global.chainZoomStart     = 1.0;   //zoom mais longe
global.chainZoomMax       = 0.5;   //zoom mais perto
global.chainZoomStep      = 0.08;  //quanto aumenta o zoom

global.chainZoomMinLimit  = 0.4;   //trava de segurança, nunca passa disso
global.chainZoomMaxLimit  = 1.2;   //trava de segurança, nunca fica mais "longe" que isso

global.chainReactionCount = 0;     //quantos morreram nessa cadeia
global.chainActive        = false;
///@description Câmera segue o mouse, mas só quando ele sai do raio de tolerância central
function camera_update_free()
{
    with (obj_camGridshift)
    {
        var _effectiveRadius = deadZoneRadius *zoom;
        
        var _minX = viewW /2 -freeMargin;
        var _maxX = room_width  -viewW /2 +freeMargin;
        var _minY = viewH /2 -freeMargin;
        var _maxY = room_height -viewH /2 +freeMargin;
        
        var _mx = clamp(mouse_x, _minX, _maxX);
        var _my = clamp(mouse_y, _minY, _maxY);
        
        var _dist = point_distance(zoomTargetX, zoomTargetY, _mx, _my);
        
        if (_dist > _effectiveRadius)
        {
            var _dir    = point_direction(zoomTargetX, zoomTargetY, _mx, _my);
            var _excess = _dist - _effectiveRadius;
            
            zoomTargetX += lengthdir_x(_excess, _dir);
            zoomTargetY += lengthdir_y(_excess, _dir);
        }
        
        zoomTargetX = clamp(zoomTargetX, _minX, _maxX);
        zoomTargetY = clamp(zoomTargetY, _minY, _maxY);
    }
}

///@description Câmera travada no centro do grid.
function camera_update_locked()
{
    with (obj_camGridshift)
    {
        var _centerX = obj_gridManager.gridOriginX +(obj_gridManager.gridW *obj_gridManager.cellSize) /2;
        var _centerY = obj_gridManager.gridOriginY +(obj_gridManager.gridH *obj_gridManager.cellSize) /2;
        
        zoomTargetX = _centerX;
        zoomTargetY = _centerY;
    }
}

///@description Troca o modo da câmera ("free" ou "locked").
function camera_set_mode(_mode)
{
    obj_camGridshift.camMode = _mode;
}

///@description Dá um zoom rápido (in ou out) e volta ao normal.
function camera_zoom_pulse(_intensity, _duration)
{
    with (obj_camGridshift)
    {
        zoomTarget = _intensity;
        alarm[0] = _duration; //volta ao normal depois de X frames
    }
}

///@description Foca a câmera nas células afetadas, com zoom que aumenta conforme a cadeia avança
function camera_focus_chain(_cells, _is_final)
{
    if (array_length(_cells) == 0) return;
    
    var _sumX =  0;
    var _sumY =  0;
    var _minX =  999999;
    var _maxX = -999999;
    var _minY =  999999;
    var _maxY = -999999;
    
    for (var _i = 0; _i < array_length(_cells); _i++)
    {
        var _pos = grid_to_room(_cells[_i][0], _cells[_i][1]);
        _sumX += _pos[0];
        _sumY += _pos[1];
        _minX =  min(_minX, _pos[0]);
        _maxX =  max(_maxX, _pos[0]);
        _minY =  min(_minY, _pos[1]);
        _maxY =  max(_maxY, _pos[1]);
    }
    
    var _centerX = _sumX /array_length(_cells);
    var _centerY = _sumY /array_length(_cells);
    
    //Aproximadamento
    var _progressZoom = global.chainZoomStart -(global.chainReactionCount *global.chainZoomStep);
    _progressZoom = max(_progressZoom, global.chainZoomMax);
    
    //Pá cabe todo mundo
    var _spread  = max(_maxX -_minX, _maxY -_minY);
    var _zoomAmt = _progressZoom +(_spread /400);
    
    _zoomAmt = clamp(_zoomAmt, global.chainZoomMinLimit, global.chainZoomMaxLimit);
    
    with (obj_camGridshift)
    {
        camMode     = "focus";
        zoomTargetX = _centerX;
        zoomTargetY = _centerY;
        zoomTarget  = _zoomAmt;
        
        if (_is_final)
        {
            lerpSpeed = .03;
            zoomSpeed = .03;
        }
        else
        {
            lerpSpeed = .15;
            zoomSpeed = .15;
        }
    }
}