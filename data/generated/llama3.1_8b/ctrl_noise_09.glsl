// Soft FBM Cloud Layers Shader

// Uniforms
uniform vec2 iResolution; // resolution of the current screen, in pixels
uniform float iTime; // shader playback time in seconds

// Constants
const float PI = 3.14159265359;
const float OCTAVES = 6.0; // number of octaves for the noise function
const float GAIN = 0.5; // gain for the noise function

// Noise function
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    float a = lerp(
        dot(i, i),
        dot(i, i + vec2(1.0, 0.0)),
        f.x
    );

    float b = lerp(
        dot(i + vec2(0.0, 1.0), i + vec2(0.0, 1.0)),
        dot(i + vec2(0.0, 1.0), i + vec2(1.0, 1.0)),
        f.x
    );

    return mix(a, b, f.y);
}

// Soft FBM function
float softFbm(vec2 p, float lacunarity, float gain) {
    float freq = 1.0;
    float amp = 1.0;

    for (int i = 0; i < OCTAVES; i++) {
        float noiseValue = noise(p * freq);
        noiseValue = noiseValue * amp + gain * noiseValue;
        freq *= lacunarity;
        amp *= 0.5;
    }

    return noiseValue;
}

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;

    // Time-dependent offset for the noise function
    vec2 offset = vec2(sin(iTime), cos(iTime));

    // Soft FBM cloud layers
    float cloudLayer = softFbm(uv * 10.0 + offset, 2.0, GAIN);
    cloudLayer = softFbm(cloudLayer * 10.0 + offset, 2.0, GAIN);
    cloudLayer = softFbm(cloudLayer * 10.0 + offset, 2.0, GAIN);

    // Color the cloud layer
    vec3 color = vec3(cloudLayer);

    // Output the final color
    fragColor = vec4(color, 1.0);
}