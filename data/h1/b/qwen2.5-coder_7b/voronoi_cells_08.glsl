out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time in seconds since the start of the animation
uniform vec2 iResolution; // Resolution of the output image

// Function to calculate Voronoi distance
float voronoi(vec2 p) {
    vec2 n = floor(p);
    vec2 f = fract(p);
    float m = 1e9;
    for (int j = -1; j <= 1; j++) {
        for (int i = -1; i <= 1; i++) {
            vec2 g = vec2(i, j);
            vec2 o = g + vec2(
                sqrt(2.0) * sin(mod(iTime + dot(g, vec2(12.9898, 78.233)) * 43758.5453, 6.28318530718)),
                sqrt(2.0) * cos(mod(iTime + dot(g, vec2(12.9898, 78.233)) * 43758.5453, 6.28318530718))
            );
            vec2 d = o - f;
            float r = length(d);
            m = min(m, r);
        }
    }
    return m;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]
    uv.x *= iResolution.x / iResolution.y; // Aspect ratio correction

    float v = voronoi(uv * 10.0 + iTime * 0.5);
    vec3 color = vec3(v);

    fragColor = vec4(color, 1.0);
}