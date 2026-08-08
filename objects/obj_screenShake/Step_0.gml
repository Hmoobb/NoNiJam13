if (force > 0){
    
    //Valor aleatorio da tremida
    randomise();
    var _x = random_range(-force, force);
    var _y = random_range(-force, force);
    
    //Definindo o valor da viewport
    view_set_xport(view_current, _x);
    view_set_yport(view_current, _y);
}

//Diminuindo a força
force = lerp(force, 0,0.1)