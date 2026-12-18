void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;

    vec3 col = vec3(0.0);

    float t = iTime*0.1;
    float a = sin(t + uv.y*10.0);
    float b = sin(t + uv.x*10.0 + a*0.1);
    float c = sin(t + uv.x*10.0 + b*0.1);

    col = vec3(
        sin(a + c + t)*0.5 + 0.5,
        sin(b + c + t)*0.5 + 0.5,
        sin(a + b + t)*0.5 + 0.5
    );

    fragColor = vec4(col,1.0);
}