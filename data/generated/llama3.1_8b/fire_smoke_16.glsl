void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);
    float time = iTime*0.1;

    // Background
    col += 0.2 + sin((uv.x+time)*10.0)*0.1;

    // Flames
    float flame = sin((uv.x+time)*10.0 + sin((uv.y+time)*10.0)*3.0)*0.5 + 0.5;
    col += vec3(flame, flame, flame)*0.8;

    // Embers
    float ember = sin((uv.x+time)*5.0 + sin((uv.y+time)*5.0)*2.0)*0.5 + 0.5;
    col += vec3(ember, ember, ember)*0.3;

    // Shadows
    col += vec3(0.1, 0.1, 0.1)*0.5 + sin((uv.x+time)*5.0)*0.1;

    // Lighting
    col += vec3(0.9, 0.7, 0.5)*0.5 + sin((uv.x+time)*10.0)*0.1;

    // Output
    fragColor = vec4(col,1.0);
}