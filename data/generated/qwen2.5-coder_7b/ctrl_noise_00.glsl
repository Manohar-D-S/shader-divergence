// Shadertoy fragment shader for fractal-noise clouds

// Function to calculate fractal noise
float fractalNoise(vec2 p) {
    float n = 0.0;
    float a = 0.5;
    float f = 1.0;
    float amp = 1.0;
    for (int i = 0; i < 8; i++) {
        n += a * noise(p * f);
        f *= 2.0;
        a *= 0.5;
    }
    return n;
}

// Function to calculate noise using Perlin noise
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    float n = i.x + i.y * 57.0;
    return mix(mix(mix(hash(n + 0.0), hash(n + 1.0), u.x), mix(hash(n + 57.0), hash(n + 58.0), u.x), u.y),
               mix(mix(hash(n + 57.0), hash(n + 58.0), u.x), mix(hash(n + 114.0), hash(n + 115.0), u.x), u.y), u.x);
}

// Function to hash a float to get a pseudo-random value
float hash(float n) {
    return fract(sin(n) * 43758.5453);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the y-axis

    // Time-based drift
    float drift = iTime * 0.1;

    // Calculate the position of the cloud
    vec2 cloudPos = uv + vec2(drift, 0.0);

    // Calculate the fractal noise
    float noiseValue = fractalNoise(cloudPos * 10.0);

    // Map the noise value to a color
    vec3 color = vec3(noiseValue, noiseValue * 0.5, noiseValue * 0.2);

    // Apply a gradient to the color
    color = mix(vec3(0.8, 0.9, 1.0), vec3(1.0, 1.0, 1.0), noiseValue);

    // Set the fragment color
    fragColor = vec4(color, 1.0);
}