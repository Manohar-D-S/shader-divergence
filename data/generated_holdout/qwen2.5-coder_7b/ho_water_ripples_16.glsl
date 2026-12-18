void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 0.1;

    vec2 center = vec2(0.0, 0.0);
    float distance = length(uv - center);
    float wave = sin(distance * scale - time) * 0.5 + 0.5;

    vec3 color = vec3(wave, wave * 0.8, wave * 0.6);
    color = mix(vec3(0.0, 0.0, 0.1), color, 0.5);

    fragColor = vec4(color, 1.0);
}