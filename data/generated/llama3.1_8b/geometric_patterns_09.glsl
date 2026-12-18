uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float angle = atan(uv.y, uv.x);
    float radius = length(uv);

    float hexSize = 0.1 + sin(iTime * 10.0) * 0.05;
    float hexSpacing = 0.2 + sin(iTime * 5.0) * 0.05;

    vec2 hexPos = vec2(
        hexSpacing * (floor((angle + 3.14159) / (2.0 * 3.14159)) + 0.5),
        hexSpacing * (floor((angle + 3.14159) / (2.0 * 3.14159) + 0.5) + 0.5)
    );

    if (length(hexPos - uv) < hexSize) {
        vec3 col = vec3(
            sin(angle + iTime * 2.0),
            cos(angle + iTime * 2.0),
            sin(angle + iTime * 2.0)
        );
        fragColor = vec4(col, 1.0);
    } else {
        fragColor = vec4(0.0);
    }
}