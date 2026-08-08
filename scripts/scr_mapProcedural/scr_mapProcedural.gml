
//Tamanho da grid do mapa
#macro mapGridSize 32

//Quantidade de linhas e colunas
#macro mapGridW 24 //linhas
#macro mapGridH 16 //Colunas

//Posição inicial da grid
#macro mapGridX 12 //Eixo x
#macro mapGridY 8  //Eixo y

//Quantidade de salas
#macro mapQtMaxRoom 13
#macro mapQtMinRoom 7

//Direções de cada porta com binario
#macro mapDoorT 1
#macro mapDoorR 2
#macro mapDoorB 4
#macro mapDoorL 8

enum roomType
{
    //Salas PADRÕES
    roomEmpty       ,
    roomStart       ,
    roomNormal      ,
    
    //Sala de ITENS
    roomLoot01      ,
    roomLoot02      ,
    
    //Sala de INIMIGOS
    roomEnemies01   ,
    roomEnemies02   ,
    
    //Sala de CHEFES
    roomEnemyBoss   ,
}

///@description Cria estrutura de sala
function mapRoomConstructor(_x, _y, _id = -1) constructor
{
    x = _x;
    y = _y;
    
    //Contador do id
    static __roomId = 0;
    if (_id == -1)
    {
        //Define o id
        id = __roomId;
        //Aumentando o valor
        __roomId ++;
    }
    else //Tenho um  id
    {
        id = _id;
    }
}

///@description Cria a grid do mapa.
function mapGridCreate()
{
    var _grid = [0, 0];
    
    for (var i = 0; i < mapGridW; i++)
    {
        for (var j = 0; j < mapGridH; j++)
        {
            _grid[i, j] = roomType.roomEmpty;
        }
    }
    var _gridWithRoom = mapRoomCreate(_grid);
    return _gridWithRoom;
}


///@description Cria cada sala.

///@param {Array} _grid Cria salas com base na grid do mapa criado (mapGridCreate).
function mapRoomCreate(_grid)
{
    //Grid com id de cada sala
    var _roomListId = [0, 0];
    //Limpando o array
    for (var i = 0; i < mapGridW; i++)
    {
        for (var j = 0; j < mapGridH; j++)
        {
            _roomListId[i, j] = -1;
        }
    }
    
    //Posição da sala inicialmente
    var _x = mapGridX;
    var _y = mapGridY;
    
    var _room = new mapRoomConstructor(_x, _y);
    
    var _roomList = [_room];
    
    //Definindo a posição inicial da sala inicial
    _grid[_x, _y] = roomType.roomStart;
    
    //Passando o id para a sala criada
    _roomListId[_x, _y] = _room.id;
    
    //Lista de direções
    var _roomDir = 
    [
        [ 1,  0], //Direita      0
        [ 0, -1], //Cima         1
        [-1,  0], //Esquerda     2
        [ 0,  1], //Baixo        3
    ]
    
    //Direção aleatoria
    var _dir = irandom(3);
    
    //Definindo a quantidade de salas para criar
    var _qtRooms = irandom_range(mapQtMinRoom, mapQtMaxRoom);
    
    //Evita o while infinito
    var _attempt = 1000;
    //Criando as salas dentro da quantidade definida
    while (_qtRooms > 0)
    {
        //Condição pra encerrar o laço de repetição
        _attempt --;
        if (_attempt <= 0) break;
        
        var _chance, _percentage = 70; //Porcentagem do level ser reto.
        //Mudando a direção com chance
        _chance     = random(100);
        if (_chance > _percentage)
        {
            _dir = irandom(3);
        }
        
        //Defini direção
        var _dirX = _x + _roomDir[_dir, 0];
        var _dirY = _y + _roomDir[_dir, 1];
        
        //Limitando dentro da grid
        if (_dirX < 0 or _dirY < 0 or _dirX > mapGridW-1 or _dirY > mapGridH-1)
        {
            continue;
        }
        
        //Verificando se tem espaço live para a proxima sala
        var _nextRoom = _grid[_dirX, _dirY];
        if (_nextRoom != roomType.roomEmpty)
        {
            continue;
        }
        
        //Checa a quantidade de vizinho
        var _qtNeighbor = mapNeighborCount(_grid, _dirX, _dirY);
        
        //Chance para voltar ao começo se tiver muito vizinho
        _chance = random(100);
        if (_chance > _percentage)
        {
            _x = mapGridX;
            _y = mapGridY;
            
            continue;
        }
        else if (_chance > _percentage/2) //Chance de não voltar pro inicio
        {
        	var _listSize = array_length(_roomList);
            if (_listSize > 8)
            {
                var _index = _listSize div 2;
                var _pos   = _roomList[_index];
                
                _x = _pos.x;
                _y = _pos.y;
                
                continue;
            }
        }
        
        
        //A sala vai ser normal
        _grid[_dirX, _dirY] = roomType.roomNormal;
        
        //Diminuindo a quantidade
        _qtRooms--;
        
        //Muda a posição
        _x = _dirX;
        _y = _dirY;
        
        //Salvando a sala criada
        var _newRoom = new mapRoomConstructor(_x, _y);
        
        //Salvando o id da sala no array
        _roomListId[_x, _y] = _newRoom.id;
        
        array_push(_roomList, _newRoom);
        
        //Adiciona uma chance de expandir a sala
        _chance = random(100)
        if (_chance > _percentage+_chance/4)
        {
            //Chance para expandir mais de uma vez
            var _value = 1;
            repeat (4)
            {
                var _extraRoom = mapRoomExpand(_grid, _x, _y, _newRoom.id);
                
                if (_extraRoom != false)
                {
                    array_push(_roomList, _extraRoom);
                    
                    _x = _extraRoom.x;
                    _y = _extraRoom.y;
                    
                    _roomListId[_x, _y] = _extraRoom.id;
                }
            }
            _value ++;
            //Chance para não aumentar sala extra
            var _deathExpand = random(_value);
            if (_deathExpand > 1)
            {
                break;
            }
        }
    }
    
    var _data = 
    {
        grid : _grid       ,
        list : _roomList   ,
        ids  : _roomListId ,
    }
    return _data;
}

///@description Define salas que vai ser criada.

///@param {Array} _grid  Grid do mapa.
///@param {Real}  _queue Fila de criação das salas.
function mapRoomsAplly(_grid, _queue)
{
    //Tamanho do meu mapa (Ultima sala)
    var _size = array_length(_queue) -1;
    
    #region ULTIMA SALA
    
    var _roomBoss = _queue[_size];
    //Define a posição da sala do boss
    var _bossX = _roomBoss.x;
    var _bossY = _roomBoss.y;
    //Muda pra sala do boss
    _grid[_bossX, _bossY] = roomType.roomEnemyBoss;
    
    
    
    #endregion
    
    #region SALAS DO MEIO DE LOOTS
    
    /*
    
    //Sala do meio
    var _half01 = _size -1; //01
    var _half02 = _size -2; //02
    //Define a sala
    var _roomLoot01 = _queue[_half01]; //01
    var _roomLoot02 = _queue[_half02]; //02
    //Posição da sala do meio 01
    var _halfRoom01X = _roomLoot01.x;
    var _halfRoom01Y = _roomLoot01.y;
    //Posição da sala do meio 02
    var _halfRoom02X = _roomLoot02.x;
    var _halfRoom02Y = _roomLoot02.y;
    //Muda a sala do mmeio
    _grid[_halfRoom01X, _halfRoom01Y] = roomType.roomLoot01;
    _grid[_halfRoom02X, _halfRoom02Y] = roomType.roomLoot02;
    
    */
    
    #endregion
    
    #region SALAS DO MEIO DE INIMIGOSS
    
    /*
    
    //Sala do meio
    var _halfEnemies01 = _size -1; //01
    var _halfEnemies02 = _size -2; //02
    //Define a sala
    var _roomEnemies01 = _queue[_halfEnemies01]; //01
    var _roomEnemies02 = _queue[_halfEnemies02]; //02
    //Posição da sala do meio 01
    var _halfRoomEnemies01X = _roomEnemies01.x;
    var _halfRoomEnemies01Y = _roomEnemies01.y;
    //Posição da sala do meio 02
    var _halfRoomEnemies02X = _roomEnemies02.x;
    var _halfRoomEnemies02Y = _roomEnemies02.y;
    //Muda a sala do mmeio
    _grid[_halfRoomEnemies01X, _halfRoomEnemies01Y] = roomType.roomEnemies01;
    _grid[_halfRoomEnemies02X, _halfRoomEnemies02Y] = roomType.roomEnemies02;
    
    */
    
    #endregion
}

///@description Expande o tamanho da sala.

///@param {Array} _grid Grid do mapa.
///@param {Real}  _x    Posição x da sala.
///@param {Real}  _y    Posição y da sala.
///@param {Real}  _id   Id da sala

function mapRoomExpand(_grid, _x, _y, _id)
{
    //Direção da sala
    var _dir = irandom(3);
    
    //Lista de direções
    var _roomDir = 
    [
        [ 1,  0], //Direita      0
        [ 0, -1], //Cima         1
        [-1,  0], //Esquerda     2
        [ 0,  1], //Baixo        3
    ]
    
    //Define a posição
    var _dirX = _x + _roomDir[_dir, 0]
    var _dirY = _y + _roomDir[_dir, 1]
    
    //Garantindo dentro do array
    if (_dirX < 0 or _dirY  < 0 or _dirX > mapGridW-1 or _dirY > mapGridH-1)
    {
        return false;
    }
    
    //Dentro da grid
    //Verifca a room livre
    var _nextRoom = _grid[_dirX, _dirY];
    if (_nextRoom == roomType.roomEmpty)
    {
        _grid[_dirX, _dirY] = roomType.roomNormal;
        
        //Define o id da sala mesclada
        var _room = new mapRoomConstructor(_dirX, _dirY, _id);
        
        //Criou a sala adiciona
        return _room;
    }
    //Não criou a sala
    return false;
}


///@description Contador de vizinhos e controlador.

///@param {Array} _grid Mapa da grid.
///@param {Real}  _x    Posição x da sala.
///@param {Real}  _y    Posição y da sala.
function mapNeighborCount(_grid, _x, _y)
{
    //Quantidade de vizinnhos
    var _qtNeighbor = 0;
    
    //Lista de direções
    var _roomDir = 
    [
        [ 1,  0], //Direita      0
        [ 0, -1], //Cima         1
        [-1,  0], //Esquerda     2
        [ 0,  1], //Baixo        3
    ]
    
    //Checagem de vizinho
    for (var i = 0; i < 4; i++)
    {
        //Olha o vizinho
        var _neighborX = _x +_roomDir[i, 0];
        var _neighborY = _y +_roomDir[i, 1];
        
        //Limitando pra olhar dentro da grid
        if (_neighborX < 0 or _neighborY < 0 or _neighborX > mapGridW-1 or _neighborY > mapGridH-1)
        {
            continue;
        }
        
        //Vizinho
        var _neighbor = _grid[_neighborX, _neighborY];
        if (_neighbor != roomType.roomEmpty)
        {
            _qtNeighbor++;
        }
    }
    return _qtNeighbor;
}

///@description Calcula a distancia da sala inicial.

///@param {Array} _grid Mapa da grid.
function mapRoomDistance(_grid)
{
    //Array de distancia
    var _dist = [0, 0];
    
    for (var i = 0; i < mapGridW; i++)
    {
        for (var j = 0; j < mapGridH; j++)
        {
            //Limpa todo o array
            _dist[i, j] = -1;
        }
    }
    
    //Posição inicial da grid
    var _room = new mapRoomConstructor(mapGridX, mapGridY);
    
    //Define a distancia da primeira sala
    var _x = _room.x;
    var _y = _room.y;
    _dist[_x, _y] = 0;
    
    
    //Lista de todas as salas em sequencia
    var _queue = [_room];
    
    //Lista de direções
    var _roomDir = 
    [
        [ 1,  0], //Direita      0
        [ 0, -1], //Cima         1
        [-1,  0], //Esquerda     2
        [ 0,  1], //Baixo        3
    ]
    
    //Define a posição na fila
    var _pos = 0;
    
    //Final da fila
    while (_pos < array_length(_queue))
    {
        //Sala atual
        var _curRoom = _queue[_pos];
        
        
        //Adicionando valor para sair do loop infinito
        _pos++;
        
        _x = _curRoom.x;
        _y = _curRoom.y;
        
        //Verifica vizinho
        for (var i = 0; i < 4; i++)
        {
            //Direção de cada vizinho
            var _neighborX = _x + _roomDir[i, 0];
            var _neighborY = _y + _roomDir[i, 1];
            
            //Garantindo que tá dentro da grid
            if (_neighborX < 0 or _neighborY < 0 or _neighborX > mapGridW-1 or _neighborY > mapGridH-1)
            {
                continue;
            }
            
            //Tá dentro da grid
            var _neighbor = _grid[_neighborX, _neighborY];
            
            //Se o vizinho for vazio
            if (_neighbor == roomType.roomEmpty)
            {
                continue;
            }
            
            //Distancia do vizinho
            if (_dist[_neighborX, _neighborY] != -1)
            {
                continue;
            }
            
            //Define a distancia do vizinho
            _dist[_neighborX, _neighborY] = _dist[_x, _y] +1;
            
            //Coloca o vizinho na lista
            var _roomNeighbor = new mapRoomConstructor(_neighborX, _neighborY);
            array_push(_queue, _roomNeighbor);
        }
    }
    var _data =
    {
        dist : _dist  ,
        queue: _queue ,
    }
    return _data;
}

///@description Detecta a posição de cada porta.

///@param {Array}    _grid         Grid do mapa.
///@param {Function} _roomsCreated Salas criada.
function mapCheckDoors(_grid, _roomsCreated, _roomId)
{
    //Salva as portas
    var _doors   = [0, 0];
    var _qtRooms = array_length(_roomsCreated);
    
    //Guarda as portas
    for (var i = 0; i < mapGridW; i++)
    {
        for (var j = 0; j < mapGridH; j++)
        {
            _doors[i, j] = 0;
        }
    }
    
    //Checagem pela lista de salas
    for (var i = 0; i < _qtRooms; i++)
    {
        //Sala atual
        var _curRoom = _roomsCreated[i];
        //Id da sala atual
        var _id = _curRoom.id;
        //Posição da sala atual
        var _x = _curRoom.x;
        var _y = _curRoom.y;
        
        //Define a quantidade de portas
        _doors[_x, _y] = 0;
        
        //Checa em cima
        if (_y > 0 and _grid[_x, _y -1] != roomType.roomEmpty and _id != _roomId[_x, _y-1])
        {
            _doors[_x, _y] += mapDoorT;
        }
        
        //Checa na direita
        if (_x < mapGridW -1 and _grid[_x +1, _y] != roomType.roomEmpty and _id != _roomId[_x+1, _y])
        {
            _doors[_x, _y] += mapDoorR;
        }
        
        //Checa em baixo
        if (_y < mapGridH-1 and _grid[_x, _y +1] != roomType.roomEmpty and _id != _roomId[_x, _y+1])
        {
            _doors[_x, _y] += mapDoorB;
        }
        
        //Checa na esquerda
        if (_x > 0 and _grid[_x -1, _y] != roomType.roomEmpty and _id != _roomId[_x-1, _y])
        {
            _doors[_x, _y] += mapDoorL;
        }
    }
    return _doors;
}


///@description Desenha a grid do mapa.

///@param {Function} _grid  Função da grid criada do mapa (mapGridCreate).
///@param {Real}     _doors Quantidade de portas.
function mapGridDraw(_grid, _doors, _roomId)
{
    //Linhas
    for (var i = 0; i < mapGridW; i++)
    {
        //draw_line(0, i *mapGridSize, mapGridW * mapGridSize, i *mapGridSize);
    }
    
    //Colunas
    for (var j = 0; j < mapGridH; j ++)
    {
        //draw_line(j *mapGridSize, 0, j *mapGridSize, mapGridH * mapGridSize);
    }
    
    
    //Desenha as salas
    for (var i = 0; i < mapGridW; i++)
    {
        for (var j = 0; j < mapGridH; j++)
        {
            //Salva a sala atual
            var _curRoom = _grid[i,j];
            
            //Posições
            var _x1     =   i *mapGridSize;
            var _y1     =   j *mapGridSize;
            var _x2     = _x1 +mapGridSize;
            var _y2     = _y1 +mapGridSize;
            
            //Centro do texto
            var _cx     =   i *mapGridSize +mapGridSize/2;
            var _cy     =   j *mapGridSize +mapGridSize/2;
            //Texto de cada sala
            var _txt    = "N";
            
            //Identificação da sala
            var _id     = _roomId[i, j];
            
            //Cor do quadradado
            var _colour = c_white;
            
            if (_curRoom != roomType.roomEmpty)
            {
                //Troca a sala
                switch (_curRoom)
                {
                    //Salas padrões
                    case roomType.roomEmpty:
                        _txt    = " ";
                        _colour = c_black;
                    break;
                    
                    case roomType.roomStart:
                        _txt    = "S";
                        _colour = c_lime;
                    break;
                    
                    case roomType.roomNormal:
                        _txt    = "N";
                        _colour = c_white;
                    break;
                    
                    //Salas de itens
                    case roomType.roomLoot01:
                        _txt    = "L1";
                        _colour = c_yellow;
                    break;
                    
                    case roomType.roomLoot02:
                        _txt    = "L2";
                        _colour = c_yellow;
                    break;
                    
                    //Sala de inimigos
                    case roomType.roomEnemies01:
                        _txt    = "E1";
                        _colour = c_maroon;
                    break;
                    
                    case roomType.roomEnemies02:
                        _txt    = "E2";
                        _colour = c_maroon;
                    break;
                    
                    //Sala do chefe
                    case roomType.roomEnemyBoss:
                        _txt    = "B";
                        _colour = c_red;
                    break;
                }
                
                //Cor de fundo
                draw_set_colour(_colour);
                draw_rectangle(_x1, _y1, _x2, _y2, 0);
                //Cor da borda
                draw_set_colour(c_black);
                //draw_rectangle(_x1, _y1, _x2, _y2, 1);
                
                //Condição para desenhar as linhas com mesclagem
                //Descobrindo os vizinho
                //Cima
                var _neighborT = j > 0 ? _roomId[i, j-1] : -1;
                //Baixo
                var _neighborB = j < mapGridH-1 ? _roomId[i, j+1] : -1;
                //Esquerda
                var _neighborL = i > 0 ? _roomId[i-1, j] : -1;
                //Direita
                var _neighborR = i < mapGridW-1 ? _roomId[i+1, j] : -1;
                
                //Desenhando borda
                var _l = 2;
                
                //Condição
                if (_id != _neighborT)
                {
                    //Borda de cima
                    draw_line_width(_x1, _y1, _x2, _y1, _l);
                }
                
                //Condição
                if (_id != _neighborB)
                {
                    //Borda de baixo
                    draw_line_width(_x1, _y2, _x2, _y2, _l);
                }
                
                //Condição
                if (_id != _neighborL)
                {
                    //Borda esquerda
                    draw_line_width(_x1, _y1, _x1, _y2, _l);
                }
                
                //Condição
                if (_id != _neighborR)
                {
                    //Borda direita
                    draw_line_width(_x2, _y1, _x2, _y2, _l);
                }
                
                //Texto de acordo com o tipo da sala
                draw_set_halign(1);
                draw_set_valign(1);
                
                
                //Desenhando as portas
                //Porta atual
                var _door       = _doors[i, j];
                //Tamanho da porta
                var _sizeX      = mapGridSize/ 4;
                var _sizeY      = mapGridSize/10;
                //Cor da  porta
                var _doorColour = c_orange;
                draw_set_colour(_doorColour);
                
                //Porta cima
                if (_door & mapDoorT)
                {
                    //Tem porta em cima
                    draw_rectangle(_cx -_sizeX/2, _y1, _cx +_sizeX/2, _y1 +_sizeY, 0);
                }
                
                //Porta direita
                if (_door & mapDoorR)
                {
                    draw_rectangle(_x2, _cy -_sizeX/2, _x2 -_sizeY, _cy +_sizeX, 0);
                }
                
                //Porta baixo
                if (_door & mapDoorB)
                {
                    draw_rectangle(_cx -_sizeX/2, _y2, _cx +_sizeX/2, _y2 -_sizeY, 0);
                }
                
                //Porta esquerda
                if (_door & mapDoorL)
                {
                    draw_rectangle(_x1, _cy -_sizeX/2, _x1 +_sizeY, _cy +_sizeX, 0);
                }
                
                //Desenha a quantidade de portas
                //Cor do texto
                var _fontColour = c_black;
                draw_set_colour(_fontColour);
                
                _txt = _roomId[i, j];
                
                draw_text(_cx, _cy, _txt);
                
                draw_set_halign(-1);
                draw_set_valign(-1);
                draw_set_colour(-1);
            }
        }
    }
}