#region SEGUE OTO CABA
if (keyboard_check(vk_space))
{
    //Colocar pra seguir o inimigo mais proximo.
    state(obj_entity00);
}
else
{ 
    state(obj_player);
}
#endregion
//zoom()