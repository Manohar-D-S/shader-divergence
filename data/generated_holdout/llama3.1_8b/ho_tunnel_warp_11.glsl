void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    float radius = 0.4;
    float angle = atan(uv.y - center.y, uv.x - center.x);
    float dist = length(uv - center);

    float time = iTime * 0.1;
    float freq = 10.0;
    float wave = sin((angle + time) * freq) * 0.5 + 0.5;

    vec3 col = vec3(0.0);
    if (dist < radius) {
        col = vec3(0.1, 0.2, 0.3) + wave * vec3(0.5, 0.7, 1.0);
    } else {
        col = vec3(0.0);
    }

    fragColor = vec4(col, 1.0);
}