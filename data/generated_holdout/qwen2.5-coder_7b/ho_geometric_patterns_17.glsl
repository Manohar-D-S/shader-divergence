void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 0.1 + sin(time) * 0.05;

    vec2 gridUv = uv * scale;
    float hexSize = 0.1;
    float hexGrid = abs(fract(gridUv.x * 0.5 + gridUv.y) * 2.0 - 1.0) - hexSize;
    hexGrid = abs(hexGrid) * 2.0 - hexSize;

    float color = smoothstep(0.0, 0.1, hexGrid);
    color = 1.0 - color;

    fragColor = vec4(vec3(color), 1.0);
}