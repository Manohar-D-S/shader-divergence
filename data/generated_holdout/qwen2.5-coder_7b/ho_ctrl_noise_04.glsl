// Shadertoy-compatible GLSL shader for drifting fbm clouds across the sky
// Only iTime and iResolution may be used as inputs

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y coordinate

    // Time-based offset for drifting effect
    float timeOffset = iTime * 0.5;

    // FBM (Fractal Brownian Motion) parameters
    float fbmScale = 10.0;
    float fbmPersistence = 0.5;
    float fbmOctaves = 8.0;
    float fbmLacunarity = 2.0;

    // Calculate FBM value
    float fbmValue = 0.0;
    float amplitude = 1.0;
    float frequency = 1.0;
    for (float i = 0.0; i < fbmOctaves; i++) {
        vec2 offset = uv * frequency + timeOffset;
        fbmValue += amplitude * noise(offset);
        amplitude *= fbmPersistence;
        frequency *= fbmLacunarity;
    }

    // Normalize FBM value
    fbmValue = (fbmValue + 1.0) * 0.5;

    // Cloud color
    vec3 cloudColor = vec3(1.0, 1.0, 1.0) * fbmValue;

    // Sky color
    vec3 skyColor = vec3(0.1, 0.2, 0.3);

    // Blend cloud and sky
    fragColor = vec4(mix(skyColor, cloudColor, fbmValue), 1.0);
}

// Simple noise function
float noise(vec2 p) {
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}