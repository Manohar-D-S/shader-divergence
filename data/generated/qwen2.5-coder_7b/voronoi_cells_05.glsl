out vec4 FragColor;

uniform vec2 iResolution; // iResolution = iResolution.xy
uniform float iTime;      // iTime = iTime

// Cellular noise function
float cellular(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);

    float n = 0.0;
    for (int j = -1; j <= 1; j++) {
        for (int k = -1; k <= 1; k++) {
            vec2 g = vec2(j, k);
            vec2 o = hash(i + g);
            vec2 r = f - o;
            float d = length(r);
            n = max(n, 1.0 - d * 10.0);
        }
    }
    return n;
}

// Hash function
vec2 hash(vec2 p) {
    return fract(sin(vec2(dot(p, vec2(127.1, 311.7)), dot(p, vec2(269.5, 183.3)))) * 43758.5453);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float noise = cellular(uv * 10.0 + iTime);
    noise = smoothstep(0.0, 0.1, noise);

    vec3 color = vec3(noise);
    color += vec3(1.0, 0.5, 0.0) * smoothstep(0.0, 0.1, noise) * 0.5;

    fragColor = vec4(color, 1.0);
}