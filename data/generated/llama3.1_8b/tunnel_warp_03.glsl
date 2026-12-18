void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    float dist = length(uv - center);
    float angle = atan(uv.y - center.y, uv.x - center.x);
    float pulsing = sin(iTime + dist * 10.0);
    float wormhole = smoothstep(0.0, 0.2, pulsing);
    vec3 col = vec3(0.0);
    col += vec3(1.0, 0.0, 0.0) * wormhole;
    col += vec3(0.0, 1.0, 0.0) * (1.0 - wormhole);
    col += vec3(0.0, 0.0, 1.0) * (1.0 - wormhole) * wormhole;
    fragColor = vec4(col, 1.0);
}