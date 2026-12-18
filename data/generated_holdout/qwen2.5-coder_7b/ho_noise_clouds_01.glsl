// Perlin noise function
float perlin(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    vec2 u = f * f;
    vec2 v = 1.0 - u;
    vec2 a = vec2(0.0, 1.0);
    vec2 b = vec2(1.0, 0.0);
    vec2 c = vec2(1.0, 1.0);
    vec2 d = vec2(0.0, 0.0);
    vec2 hash = vec2(i.x + i.y * 57.0, i.x * 57.0 + i.y);
    vec2 grad = vec2(sin(hash.x), cos(hash.y));
    vec2 grad2 = vec2(sin(hash.x + 31.0), cos(hash.y + 31.0));
    return dot(grad, f) + dot(grad2, v) * u.x * u.y;
}

// Main fragment shader function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;

    vec3 color = vec3(0.0);

    // Layered cloud noise
    for (int i = 0; i < 8; i++) {
        float layerScale = scale * pow(2.0, float(i));
        float layerTime = time * pow(2.0, float(i));
        float noise = perlin(uv * layerScale + layerTime);
        color += noise * vec3(1.0 - float(i) / 8.0);
    }

    // Soften the edges
    color = smoothstep(0.0, 0.1, color);

    // Saturate the color
    color = clamp(color, 0.0, 1.0);

    fragColor = vec4(color, 1.0);
}