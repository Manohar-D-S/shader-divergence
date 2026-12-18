void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    float radius = 0.4;
    float pulsing = sin(iTime * 10.0) * 0.5 + 0.5;
    float dist = length(uv - center);
    float angle = atan(uv.y - center.y, uv.x - center.x);
    float wormhole = smoothstep(radius, radius * pulsing, dist);
    vec3 color = vec3(wormhole);
    fragColor = vec4(color, 1.0);
}