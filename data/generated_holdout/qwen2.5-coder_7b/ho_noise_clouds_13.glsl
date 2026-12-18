// Perlin noise function
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    return mix(mix(mix(dot(i + vec2(0.0, 0.0), vec2(89.83, 27.18)),
                       dot(i + vec2(1.0, 0.0), vec2(27.18, 89.83)),
                       u.x),
                  mix(dot(i + vec2(0.0, 1.0), vec2(89.83, 27.18)),
                       dot(i + vec2(1.0, 1.0), vec2(27.18, 89.83)),
                       u.y),
                  u.x),
             mix(mix(dot(i + vec2(0.0, 0.0), vec2(27.18, 89.83)),
                  dot(i + vec2(1.0, 0.0), vec2(89.83, 27.18)),
                  u.x),
                  mix(dot(i + vec2(0.0, 1.0), vec2(27.18, 89.83)),
                       dot(i + vec2(1.0, 1.0), vec2(89.83, 27.18)),
                       u.y),
                  u.y),
             u.y);
}

// Main shader function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float opacity = 0.0;

    for (int i = 0; i < 8; i++) {
        float layerScale = scale * pow(0.5, float(i));
        float layerTime = time * pow(0.5, float(i));
        float layerOpacity = noise(uv * layerScale + layerTime) * 0.5 + 0.5;
        opacity += layerOpacity * pow(0.5, float(i));
    }

    fragColor = vec4(vec3(opacity), opacity);
}