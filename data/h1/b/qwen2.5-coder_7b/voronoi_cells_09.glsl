out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Cellular noise function
float cellular(vec2 uv) {
    vec2 i = floor(uv);
    vec2 f = fract(uv);

    float d = 1.0;
    for (int j = -1; j <= 1; j++) {
        for (int k = -1; k <= 1; k++) {
            vec2 neighbor = vec2(j, k);
            vec2 offset = neighbor + vec2(
                fract(sin(mod(dot(i + neighbor, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453),
                fract(sin(mod(dot(i + neighbor, vec2(12.9898, 78.233) * 2.0), 6.28318530718)) * 43758.5453)
            );
            vec2 p = i + offset - f;
            vec2 dist = abs(p);
            float distLength = length(dist);
            if (distLength < d) {
                d = distLength;
            }
        }
    }
    return d;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv = uv * 2.0 - 1.0;

    float noise = cellular(uv * 10.0 + iTime * 0.5);
    noise = smoothstep(0.0, 0.1, noise);

    vec3 color = vec3(noise);
    color = mix(color, vec3(1.0, 0.5, 0.0), smoothstep(0.0, 0.1, noise * 10.0));

    fragColor = vec4(color, 1.0);
}