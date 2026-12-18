// Main shader for fractal-noise clouds

// Input variables
uniform vec2 iResolution; // Resolution of the output image
uniform float iTime; // Current time in seconds

// Output variable
out vec4 fragColor;

// Noise function (based on Simplex noise)
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    float a = dot(i, vec2(1.0, 137.0));
    float b = dot(i, vec2(1.0, 19.0));
    float c = dot(i, vec2(1.0, 26.0));
    float d = dot(i, vec2(1.0, 43.0));

    float n = 0.0;
    n += (dot(vec2(f.x, f.y), vec2(a, b)) + dot(vec2(f.x, f.y), vec2(c, d)));
    n *= 0.5;
    n += 0.5;

    return n;
}

// Cloud function
float cloud(vec2 uv) {
    float freq = 10.0;
    float amp = 0.5;
    float off = 0.0;

    float n = noise((uv + off) * freq);
    n = smoothstep(0.0, 1.0, n);
    n *= amp;

    return n;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    uv.x *= iResolution.x / iResolution.y;

    // Drift clouds across the sky
    float t = iTime * 0.1;
    uv += vec2(sin(t), cos(t)) * 0.1;

    // Generate clouds
    float cloudDensity = cloud(uv);
    vec3 col = vec3(cloudDensity);

    // Output color
    fragColor = vec4(col, 1.0);
}