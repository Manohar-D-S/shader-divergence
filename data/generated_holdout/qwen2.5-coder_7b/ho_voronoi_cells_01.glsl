out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Cellular noise function
float cellular(vec2 uv) {
    vec2 p = floor(uv);
    vec2 f = fract(uv);
    float m = 8.0;
    float d = 1.0;
    for (int j = -1; j <= 1; j++) {
        for (int i = -1; i <= 1; i++) {
            vec2 b = vec2(i, j);
            vec2 r = b + hash(p + b);
            float d2 = dot(r - f, r - f);
            if (d2 < d) {
                d = d2;
                m = length(r);
            }
        }
    }
    return m;
}

// Hash function for cellular noise
vec2 hash(vec2 p) {
    return fract(sin(vec2(dot(p, vec2(127.1, 311.7)), dot(p, vec2(269.5, 183.3)))) * 43758.5453);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float noise = cellular(uv * 10.0 + iTime * 0.5);
    noise = smoothstep(0.0, 0.1, noise);

    vec3 color = vec3(1.0, 0.5, 0.0);
    color *= noise;

    // Glow effect
    float glow = smoothstep(0.0, 0.1, noise);
    glow = pow(glow, 2.0);
    color += glow * vec3(1.0, 0.5, 0.0);

    fragColor = vec4(color, 1.0);
}