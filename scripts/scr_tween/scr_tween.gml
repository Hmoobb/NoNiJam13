///@description Lista de animações.

enum tween_animation
{
	//Esses são os originais e estão baoms
	back,
	flat,
	elastic,
	bounce,
	ease,
	//Outras opção (não sei se ficaram boras, pode ser interessante olhar as curvas)
	linear,
	sine_in,    sine_out,    sine_inout,
	quad_in,    quad_out,    quad_inout,
	cubic_in,   cubic_out,   cubic_inout,
	quart_in,   quart_out,   quart_inout,
	quint_in,   quint_out,   quint_inout,
	expo_in,    expo_out,    expo_inout,
	circ_in,    circ_out,    circ_inout,
	back_in,    back_out,    back_inout,
	elastic_in, elastic_out, elastic_inout,
	bounce_in,  bounce_out,  bounce_inout
}

///@description Cria efeitos visuais ou pode modificar valores dinamicamente baseado em anim curve.

///@param {Asset.GMObject}       _object         Objeto que irá receber o efeito.
///@param {String}               _variable_name  Variavel a ser alterada.
///@param {Real}                 _value          Valor de alteração.
///@param {Enum.tween_animation} _animation      Animação que vai ser feita.
///@param {Real}                 _time           Tempo de execução da animação.
///@param {Function}             _callback       Retorna a função após finalizar a animação.

function gfTween(_object, _variable_name, _value, _animation = tween_animation.back, _time = 60, _callback = -1)
{
	//Mesma ordem do que foi criado em cima
	static _anim_names =
    [
		"back", "flat", "elastic", "bounce", "ease",
		"linear",
		"sine_in",    "sine_out",    "sine_inout",
		"quad_in",    "quad_out",    "quad_inout",
		"cubic_in",   "cubic_out",   "cubic_inout",
		"quart_in",   "quart_out",   "quart_inout",
		"quint_in",   "quint_out",   "quint_inout",
		"expo_in",    "expo_out",    "expo_inout",
		"circ_in",    "circ_out",    "circ_inout",
		"back_in",    "back_out",    "back_inout",
		"elastic_in", "elastic_out", "elastic_inout",
		"bounce_in",  "bounce_out",  "bounce_inout"
	];
    
	// Aceita tanto um valor do enum quanto o nome do canal direto (string).
	var _anim = is_string(_animation) ? _animation : _anim_names[_animation];
    
	// Já existe um tween rodando nessa mesma variável desse mesmo objeto?
	with (obj_tween)
    {
		if (object == _object && variable_name == _variable_name)
        {
			if (value == _value) return id;
			instance_destroy();
		}
	}
	// Nenhum tween ativo e a variável já está no destino só morre
	if (_object[$ _variable_name] == _value) return noone;
    
    //feather ignore GM2064
	var _tween = instance_create_depth(x, y, depth, obj_tween,
        {
			object       : _object,
			variable_name: _variable_name,
			value        : _value,
			animation    : _anim,
			time         : _time,
			anim_curve   : animcurve_get_channel(tween_curves, _anim),
			callback     : _callback
		});
	return _tween;
}
