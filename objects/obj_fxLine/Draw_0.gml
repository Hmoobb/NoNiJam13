var _t = timer /lifeTime;
draw_set_color(color);

if (mode == "recede")
{
    //A linha "recua" do início até o fim (efeito de rastro sumindo)
    var _cx1 = lerp(x1, x2, _t);
    var _cy1 = lerp(y1, y2, _t);
    draw_set_alpha(1);
    draw_line_width(_cx1, _cy1, x2, y2, thickness);
}
else
{
    //Fade uniforme com leve balanço dinâmico
    draw_set_alpha(1 -_t);
    var _dx = x2 -x1;
    var _dy = y2 -y1;
    var _len = max(1, point_distance(x1, y1, x2, y2));
    var _perpX = -_dy /_len;
    var _perpY =  _dx /_len;
    var _wobble = sin(timer *8) *1.5;
    
    draw_line_width(x1 +_perpX *_wobble, y1 +_perpY *_wobble, x2 +_perpX *_wobble, y2 +_perpY *_wobble, thickness);
}
draw_set_alpha(1);
draw_set_color(c_white);