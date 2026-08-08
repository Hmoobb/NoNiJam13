//randomise()

var _data = mapGridCreate();

grid      = _data.grid;
roomList  = _data.list;
roomId    = _data.ids;

_data     = mapRoomDistance(grid);

dist      = _data.dist;
queue     = _data.queue;

mapRoomsAplly(grid, queue);

doors     = mapCheckDoors(grid, roomList, roomId);