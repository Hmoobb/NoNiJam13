//Todos os itens
enum item
{
    noone,
    
    woodCottonCandy,
    woodDonut,
    
    total
}

//Informações dos itens
enum itemInfos
{
    name,
    description,
    type,
    rarity,
    
    total
}

//Tipos de itens
enum itemType
{
    noone,
    
    woods,
}

global.itemIndex = ds_grid_create(item.total, itemInfos.total);

ds_grid_clear(global.itemIndex, 0);

global.itemIndex[# item.woodCottonCandy, itemInfos.name       ] = "Cotton Candy";
global.itemIndex[# item.woodCottonCandy, itemInfos.description] = "Cotton Candy from the heavens...";
global.itemIndex[# item.woodCottonCandy, itemInfos.type       ] = "Wood";
global.itemIndex[# item.woodCottonCandy, itemInfos.rarity     ] = "Commom";