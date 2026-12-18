void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec2 p = uv * 2.0 - 1.0;
    p.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float rainSpeed = 0.5;
    float rainDropSize = 0.02;

    vec2 rainDropPos = vec2(sin(time + uv.x * 10.0), cos(time + uv.y * 10.0)) * 0.5 + 0.5;
    rainDropPos.y -= rainSpeed * time;

    float rainDropDist = distance(p, rainDropPos);
    float rainDropAlpha = smoothstep(rainDropSize, rainDropSize * 1.1, rainDropDist);

    vec3 waterColor = vec3(0.0, 0.3, 0.5);
    vec3 rainDropColor = vec3(0.0, 0.8, 1.0);

    vec3 water = waterColor * (1.0 - rainDropAlpha);
    vec3 rainDrop = rainDropColor * rainDropAlpha;

    fragColor = vec4(water + rainDrop, 1.0);
}