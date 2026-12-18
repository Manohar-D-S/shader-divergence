void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    uv.x += sin(time + uv.y * 10.0) * 0.1;
    uv.y += cos(time + uv.x * 10.0) * 0.1;

    uv = fract(uv * 10.0);

    vec3 color = vec3(0.0);
    color.r = smoothstep(0.4, 0.6, uv.x);
    color.g = smoothstep(0.4, 0.6, uv.y);
    color.b = smoothstep(0.4, 0.6, fract(uv.x + uv.y));

    fragColor = vec4(color, 1.0);
}