global.currentLevel = 0;

global.levelCatalog =
[
    //Wave 1
    {
        enemies:
        [
            {type: "enemy00", gridX: 4, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy00", gridX: 3, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy00", gridX: 2, gridY: 1, actions: ["waiting","moveBottom"]},
        ],
        stock       : {moveRight: 0, moveTop: 1, moveLeft: 0, dash: 0, tripleShot: 0},
        gridSize    : 5,
        playerSpawn : {gridX: 2, gridY: 3},
        qtSlot      : 2,
        tickInterval: 0.5,
        background  : spr_floorEdge5x5
    },
    //Wave 2
    {
        enemies:
        [
            {type: "enemy00", gridX: 0, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy00", gridX: 1, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy00", gridX: 2, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy00", gridX: 3, gridY: 1, actions: ["waiting","moveBottom"]},
        ],
        stock       : {moveRight: 1, moveTop: 1, moveLeft: 0, dash: 0, tripleShot: 0},
        gridSize    : 5,
        playerSpawn : {gridX: 2, gridY: 3},
        qtSlot      : 2,
        tickInterval: .5,
        background  : spr_floorEdge5x5
    },
    //Wave 3 TODO libera +1 slot(1)
    {
        enemies:
        [
            {type: "enemy00", gridX: 0, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy00", gridX: 1, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy00", gridX: 2, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy00", gridX: 3, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy00", gridX: 4, gridY: 0, actions: ["waiting","moveBottom"]},
        ],
        stock       : {moveRight: 0, moveTop: 2, moveLeft: 0, dash: 0, tripleShot: 0},
        gridSize    : 5,
        playerSpawn : {gridX: 2, gridY: 3},
        qtSlot      : 2,
        tickInterval: .5,
        background  : spr_floorEdge5x5,
        
        items:
        [
            {type: "itemSlotExpander", gridX: 2, gridY: 1}
        ]
    },
    //Wave 4 TODO libera +1 slot(2)
    {
        enemies:
        [
            //{type: "enemy01", gridX: 0, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy01", gridX: 3, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy01", gridX: 2, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy01", gridX: 3, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy01", gridX: 4, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy01", gridX: 5, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy01", gridX: 5, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy01", gridX: 6, gridY: 1, actions: ["waiting","moveBottom"]},
        ],
        stock       : {moveRight: 1, moveTop: 1, moveLeft: 1, dash: 0, tripleShot: 0},
        gridSize    : 7,
        playerSpawn : {gridX: 3, gridY: 5},
        qtSlot      : 2, //+1
        tickInterval: .5,
        background  : spr_floorEdge7x7,
        
        items:
        [
            {type: "itemSlotExpander", gridX: 4, gridY: 4}
        ]
    },
    //Wave 5
    {
        enemies:
        [
            //Fila de trás
            {type: "enemy03", gridX: 0, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy03", gridX: 2, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy03", gridX: 4, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy03", gridX: 6, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy03", gridX: 8, gridY: 1, actions: ["waiting","moveBottom"]},
            
            //Inimigos ligação frente
            {type: "enemy03", gridX: 0, gridY: 3, actions: ["waiting","moveBottom"]},
            {type: "enemy03", gridX: 0, gridY: 5, actions: ["waiting","moveBottom"]},
            
            //Inimigos ligação meio
            {type: "enemy03", gridX: 3, gridY: 5, actions: ["waiting","moveBottom"]},
            
            //Inimigo estopim02 mmeio
            {type: "enemy03", gridX: 5, gridY: 5, actions: ["waiting","moveBottom"]},
            
            //Inimigo estopim01 frente
            {type: "enemy03", gridX: 2, gridY: 6, actions: ["waiting","moveBottom"]},
        ],
        stock       : {moveRight: 2, moveTop: 1, moveLeft: 2, dash: 0, tripleShot: 0},
        gridSize    : 9,
        playerSpawn : {gridX: 4, gridY: 7},
        qtSlot      : 2, //+2
        tickInterval: .5,
        background  : spr_floorEdge9x9
    },
    //Wave 6
    {
        enemies:
        [
            {type: "enemy02", gridX: 0, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy02", gridX: 1, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy02", gridX: 2, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy02", gridX: 3, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy02", gridX: 4, gridY: 3, actions: ["waiting","moveBottom"]},
            
            {type: "enemy02", gridX: 3, gridY: 4, actions: ["waiting","moveBottom"]},
            
            {type: "enemy02", gridX: 5, gridY: 4, actions: ["waiting","moveBottom"]},
            {type: "enemy02", gridX: 6, gridY: 4, actions: ["waiting","moveBottom"]},
            {type: "enemy02", gridX: 7, gridY: 4, actions: ["waiting","moveBottom"]},
            {type: "enemy02", gridX: 8, gridY: 5, actions: ["waiting","moveBottom"]},
        ],
        stock       : {moveRight: 2, moveTop: 1, moveLeft: 2, dash: 0, tripleShot: 0},
        gridSize    : 9,
        playerSpawn : {gridX: 4, gridY: 7},
        qtSlot      : 2, //+2
        tickInterval: .5,   
        background  : spr_floorEdge9x9
    },
    //Wave 7
    {
        enemies:
        [
            //Coluna central alinhada com o spawn do player
            {type: "enemy04", gridX: 4, gridY: 3, actions: ["waiting","moveBottom"]},
            {type: "enemy04", gridX: 4, gridY: 4, actions: ["waiting","moveBottom"]},
            
            //Cluster lateral esquerdo, denso, pensado pra colisão/chain local
            {type: "enemy04", gridX: 1, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy04", gridX: 2, gridY: 3, actions: ["waiting","moveBottom"]},
            
            //Ameaça solo em movimento lateral, força reação e quebra o ritmo
            {type: "enemy04", gridX: 7, gridY: 1, actions: ["moveLeft","moveBottom"]},
            
            //Retardatário isolado, longe de tudo
            {type: "enemy04", gridX: 8, gridY: 4, actions: ["waiting","moveBottom"]},
        ],
        stock       : {moveRight: 2, moveTop: 1, moveLeft: 2, dash: 1, tripleShot : 1},
        gridSize    : 9,
        playerSpawn : {gridX: 4, gridY: 7},
        qtSlot      : 2, //+2
        tickInterval: 0.45,
        background  : spr_floorEdge9x9
    },
    //Wave 8
    {
        enemies:
        [
            {type: "enemy05", gridX: 2, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy05", gridX: 4, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy05", gridX: 6, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy05", gridX: 3, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy05", gridX: 5, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy05", gridX: 4, gridY: 2, actions: ["waiting","moveBottom"]},
            
            //Flancos isolados, exigem movimento lateral separado 
            {type: "enemy05", gridX: 0, gridY: 3, actions: ["waiting","moveBottom"]}, 
            {type: "enemy05", gridX: 8, gridY: 3, actions: ["waiting","moveBottom"]}, 
        ],
        stock       : {moveRight: 2, moveTop: 1, moveLeft: 2, dash: 0, tripleShot: 2},
        gridSize    : 9,
        playerSpawn : {gridX: 4, gridY: 7},
        qtSlot      : 2, //+2
        tickInterval: 0.45,
        background  : spr_floorEdge9x9
    },
    //Wave 9
    {
        enemies:
        [
            {type: "enemy06", gridX: 0, gridY: 3, actions: ["waiting","moveBottom"]},
            {type: "enemy06", gridX: 1, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy06", gridX: 2, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy06", gridX: 3, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy06", gridX: 4, gridY: 3, actions: ["waiting","moveBottom"]},
            {type: "enemy06", gridX: 5, gridY: 3, actions: ["waiting","moveBottom"]},
            {type: "enemy06", gridX: 6, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy06", gridX: 7, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy06", gridX: 8, gridY: 0, actions: ["waiting","moveBottom"]},
            
            //Ameaça rápida
            {type: "enemy06", gridX: 2, gridY: 6, actions: ["moveLeft","moveBottom", "moveBottom"]},
        ],
        stock       : {moveRight: 1, moveTop: 1, moveLeft: 1, dash: 1, tripleShot: 0},
        gridSize    : 9,
        playerSpawn : {gridX: 4, gridY: 7},
        qtSlot      : 2, // +2
        tickInterval: 0.45,
        background  : spr_floorEdge9x9
    },
    //Wave 10
    {
        enemies:
        [
            //Linha de enemy07 na MESMA coluna, espaçados ao longo da coluna central — alvo perfeito pro tripleShot
            {type: "enemy07", gridX: 4, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy07", gridX: 4, gridY: 1, actions: ["waiting","moveBottom"]},
            
            //Ameaças isoladas nas laterais
            {type: "enemy07", gridX: 1, gridY: 5, actions: ["waiting","moveBottom"]},
            {type: "enemy07", gridX: 7, gridY: 5, actions: ["waiting","moveBottom"]},
            
            //Cluster mais frente
            {type: "enemy04", gridX: 3, gridY: 4, actions: ["waiting","moveBottom"]},
            {type: "enemy04", gridX: 4, gridY: 5, actions: ["waiting","moveBottom"]},
            {type: "enemy04", gridX: 5, gridY: 4, actions: ["waiting","moveBottom"]},
        ],
        stock       : {moveRight: 2, moveTop: 1, moveLeft: 2, tripleShot: 1, dash: 1},
        gridSize    : 9,
        playerSpawn : {gridX: 4, gridY: 7},
        qtSlot      : 2, //+2
        tickInterval: 0.4,
        background  : spr_floorEdge9x9
    },
    //Wave 11
    {
        enemies:
        [
            //Muralha de trás
            {type: "enemy07", gridX: 0, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy07", gridX: 1, gridY: 1, actions: ["waiting","moveBottom"]},
            {type: "enemy07", gridX: 2, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy07", gridX: 4, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy07", gridX: 6, gridY: 0, actions: ["waiting","moveBottom"]},
            {type: "enemy07", gridX: 8, gridY: 0, actions: ["waiting","moveBottom"]},
            
            //Flanco esquerdo
            {type: "enemy05", gridX: 1, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy05", gridX: 2, gridY: 3, actions: ["waiting","moveBottom"]},
            {type: "enemy05", gridX: 1, gridY: 4, actions: ["waiting","moveBottom"]},
            
            //Flanco direito
            {type: "enemy06", gridX: 7, gridY: 2, actions: ["waiting","moveBottom"]},
            {type: "enemy06", gridX: 6, gridY: 3, actions: ["wainting","moveBottom"]},
            {type: "enemy06", gridX: 6, gridY: 4, actions: ["wainting","wainting"]},
            {type: "enemy06", gridX: 5, gridY: 3, actions: ["wainting","moveBottom"]},
            {type: "enemy06", gridX: 7, gridY: 4, actions: ["waiting","moveBottom"]},
            
            //Núcleo central
            {type: "enemy04", gridX: 4, gridY: 3, actions: ["waiting","moveBottom"]},
            {type: "enemy04", gridX: 3, gridY: 4, actions: ["waiting","moveBottom"]},
            {type: "enemy04", gridX: 5, gridY: 4, actions: ["waiting","moveBottom"]},
        ],
        stock       : {moveRight: 1, moveTop: 1, moveLeft: 1, dash: 1, tripleShot: 1},
        gridSize    : 9,
        playerSpawn : {gridX: 4, gridY: 7},
        qtSlot      : 4, //+2
        tickInterval: 0.4,
        background  : spr_floorEdge9x9
    },
];