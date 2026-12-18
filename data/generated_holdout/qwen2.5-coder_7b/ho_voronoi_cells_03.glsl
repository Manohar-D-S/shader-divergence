out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Function to calculate the distance to the nearest feature point
float worley(vec2 p) {
    vec2 pi = floor(p);
    vec2 pf = fract(p);
    float r = 1.0;
    for (int y = -1; y <= 1; y++) {
        for (int x = -1; x <= 1; x++) {
            vec2 g = pi + vec2(x, y);
            vec2 o = vec2(
                sqrt(3.0) * 0.5 * y,
                0.5 * x - 0.5 * y
            );
            vec2 r1 = g + o;
            vec2 r2 = g + o + vec2(1.0, 1.0);
            vec2 d1 = r1 - p;
            vec2 d2 = r2 - p;
            float d = min(length(d1), length(d2));
            r = min(r, d);
        }
    }
    return r;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Shift the UV coordinates based on time
    uv += vec2(sin(iTime * 0.5), cos(iTime * 0.5)) * 0.1;

    // Calculate Worley noise
    float noise = worley(uv * 10.0);

    // Color based on noise value
    vec3 color = vec3(noise);
    color = mix(vec3(0.0), vec3(1.0), color);

    fragColor = vec4(color, 1.0);
}