void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;

    vec3 col = vec3(0.0);

    float r = sin(iTime + uv.x * 10.0);
    float g = sin(iTime + uv.y * 10.0);
    float b = sin(iTime + (uv.x + uv.y) * 10.0);

    col = vec3(r, g, b);

    col = pow(col, vec3(1.0/2.2));

    vec2 center = iResolution.xy / 2.0;
    float dist = length(uv - center);
    float vignette = 1.0 - (dist * dist) * 0.01;

    col *= vignette;

    fragColor = vec4(col, 1.0);
}