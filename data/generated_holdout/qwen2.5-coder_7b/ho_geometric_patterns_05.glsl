void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0 + sin(time) * 2.0;
    uv *= scale;

    float hexSize = 1.0;
    float hexX = hexSize * 0.75;
    float hexY = hexSize * 0.5;

    vec2 hexGrid = floor(uv / hexSize);
    vec2 hexOffset = vec2(hexX * 0.5, hexY * 1.5);
    hexGrid.y += hexGrid.x * 0.5;
    hexGrid *= hexSize;

    vec2 hexCenter = hexGrid + hexOffset;
    vec2 hexDist = abs(uv - hexCenter) - hexSize * 0.5;

    float hexDistMax = max(hexDist.x, hexDist.y);
    float hexDistMin = min(hexDist.x, hexDist.y);
    float hexDistAvg = (hexDistMax + hexDistMin) * 0.5;

    float hexAlpha = 1.0 - smoothstep(0.0, 0.1, hexDistAvg);
    hexAlpha *= smoothstep(0.0, 0.2, hexDistMax);

    vec3 color = vec3(0.0, 0.0, 0.0);
    if (hexAlpha > 0.0) {
        color = vec3(0.8, 0.8, 0.8);
    }

    fragColor = vec4(color, hexAlpha);
}