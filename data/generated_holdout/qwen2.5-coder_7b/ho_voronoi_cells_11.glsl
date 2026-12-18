out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Function to calculate the distance to the nearest feature point
float worley(vec2 p, float k) {
    vec2 p0 = floor(p);
    vec2 p1 = p0 + 1.0;
    vec2 f = fract(p);

    float d = 1.0;
    for (int j = -1; j <= 1; j++) {
        for (int i = -1; i <= 1; i++) {
            vec2 b = vec2(float(i), float(j));
            vec2 r = p0 + b - p + vec2(k * sin(iTime + dot(b, vec2(123.45, 67.89))));
            float d2 = length(r);
            if (d2 < d) d = d2;
        }
    }
    return d;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float scale = 10.0;
    float noise = worley(uv * scale, 0.0) * 0.5 + 0.5;

    fragColor = vec4(vec3(noise), 1.0);
}