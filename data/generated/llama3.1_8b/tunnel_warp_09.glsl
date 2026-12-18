void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    float dist = length(uv - center);

    float angle = sin(iTime * 0.1) * 3.14;
    vec2 offset = vec2(cos(angle), sin(angle)) * 0.5;

    vec2 warpedUV = (uv - center + offset) * (1.0 + sin(iTime * 0.1) * 0.1) + center;

    vec3 col = vec3(
        sin(warpedUV.x * 10.0 + iTime * 0.1) * 0.5 + 0.5,
        sin(warpedUV.y * 10.0 + iTime * 0.1) * 0.5 + 0.5,
        sin((warpedUV.x + warpedUV.y) * 10.0 + iTime * 0.1) * 0.5 + 0.5
    );

    fragColor = vec4(col, 1.0);
}