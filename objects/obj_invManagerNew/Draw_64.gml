if (global.inventoryOpen)
{
    invBgDraw();
    
    drawInventory();
}
else
{
    if (layer_exists("ins_effect"))
    {
        layer_destroy("ins_effect");
    }
}