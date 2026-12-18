out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time in seconds
uniform vec2 iResolution; // Resolution of the output image

// Simple Perlin noise function
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    vec2 u = f * f;
    float n = i.x + i.y * 57.0;
    return fract(sin(n) * 43758.5453 + u.x * u.y * 42424.0);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv -= 0.5; // Center the UV coordinates at the origin
    uv.x *= iResolution.x / iResolution.y; // Aspect ratio correction

    // Time-based offset to create moving plumes
    float timeOffset = iTime * 0.5;

    // Calculate the height of the plume
    float height = noise(uv + timeOffset) * 0.5 + 0.5;

    // Calculate the color based on the height
    vec3 color = vec3(0.9, 0.8, 0.7) * (1.0 - height); // White to light gray

    // Add some subtle noise to create a more realistic effect
    color += vec3(noise(uv + timeOffset * 2.0), noise(uv + timeOffset * 3.0), noise(uv + timeOffset * 4.0)) * 0.1;

    // Set the fragment color
    fragColor = vec4(color, 1.0);
}