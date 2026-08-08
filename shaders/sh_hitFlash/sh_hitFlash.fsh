//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
    //Pega o sprite
    vec4 myColour = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
    
    //Aplica branco
    myColour.rgb = vec3(1.0, 1.0, 1.0);
    
    //Muda as cores
    gl_FragColor = myColour;
}
