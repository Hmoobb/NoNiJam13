function gfCreateParticle(_minLife = 10, _maxLife = 15, _qtMin = 2, _qtMax = 4, _sizeMin = .2, _sizeMax = .4, _x = x, _y = y, _particleType = obj_particleDefault, _particleVariable01 = spr_01particle00, _particleVariable02 = spr_02particle00, _velHpart = 1, _velVpart = 1, _ang1 = 0, _ang2 = 359, _color = c_white)
{
    //Verificando se o manager existe se não cria um
    if (!instance_exists(obj_particlesManager))
    {
        instance_create_depth(0,0,0, obj_particlesManager)
    }
    
    with(obj_particlesManager)
    {
        //Quantidade de particulas
        var _qt  = random_range(_qtMin, _qtMax);
        //Velocidade/Direção aleatoria
        var _vel = abs(_velHpart + _velVpart)
        //Criando a particula
        //Particula (Tudo dentro do repeat tem um valor INDIVIDUAL/UNICO na criação)
        repeat(_qt)
        {
            //Posição aleatoria de criação
            var _x1 = _x + random_range(-12, 12)
            var _y1 = _y + random_range(_velVpart, _velVpart * 12)
            
            //Checagem de layer
            checkLayer("ins_particles", -1000)
            //Criando objetos/particula
            var _particle = instance_create_layer(_x1, _y1, "ins_particles", _particleType)
            with (_particle)
            {
                //Velocidade aleatoria
                var _finalVel = _vel + random_range(.1, 3);
                
                //Direção 01
                var _dir01 = point_direction(0,0, _velHpart, _velVpart);
                //Direção 02
                var _dir02 = random_range(_ang1, _ang2)//random(359)
                
                //Direção Final
                var _dir  = _dir01 + _dir02
                //Tamanho
                var _size = random_range(_sizeMin, _sizeMax)
                //Tempo de vida
                var _life = random_range(_minLife, _maxLife)
                
                //ATRIBUINDO PROPRIEDADES INDIVIDUALMENTE
                //Velocidade + Direção da particula
                defaultVelH = lengthdir_x(_finalVel, _dir);
                defaultVelV = lengthdir_y(_finalVel, _dir);
                //Tamanho da particula
                defaultScale = _size
                //Direção da particula
                image_angle = _dir
                //Tempo de vida
                lifeDelay = _life
                lifeTimer = _life
                //Coloração
                defaultColor = _color
                //Sprite da particula (Aleatorizando o sprite)
                sprite_index = choose(_particleVariable01, _particleVariable02)
            }
        }
    }
}