// Shadertoy inputs
uniform float iTime;        // Time in seconds since shader start
uniform vec2 iResolution;   // Resolution of the output image

// Constants
const float PI = 3.141592653589793;
const float WATER_REFLECTANCE = 0.2;
const float RAIN_DROP_SIZE = 0.01;
const float RAIN_DROP_SPEED = 0.5;

// Function to simulate raindrop reflection
vec3 reflectRaindrop(vec3 normal, vec3 viewDir) {
    return reflect(viewDir, normal);
}

// Function to simulate raindrop effect
vec3 simulateRaindrop(vec2 uv, vec2 resolution) {
    vec2 dropPos = uv * resolution;
    vec2 dropSize = vec2(RAIN_DROP_SIZE * resolution.x, RAIN_DROP_SIZE * resolution.y);
    vec2 dropSpeed = vec2(RAIN_DROP_SPEED * resolution.x, RAIN_DROP_SPEED * resolution.y);

    // Calculate the distance from the drop position
    vec2 dropDist = abs(dropPos - dropSize * 0.5) - dropSize * 0.5;
    float dropDistLength = length(max(dropDist, 0.0));

    // Calculate the normal of the drop
    vec2 dropNormal = normalize(dropDist);
    float dropNormalLength = length(dropNormal);

    // Calculate the reflection direction
    vec3 viewDir = normalize(vec3(uv * 2.0 - 1.0, 1.0));
    vec3 reflectDir = reflectRaindrop(dropNormal, viewDir);

    // Calculate the color of the drop
    vec3 dropColor = vec3(0.0, 0.0, 1.0) * (1.0 - dropDistLength);

    // Calculate the reflection color
    vec3 reflectionColor = vec3(0.0, 0.0, 1.0) * (1.0 - dropDistLength) * WATER_REFLECTANCE;

    // Combine the drop color and reflection color
    vec3 finalColor = dropColor + reflectionColor;

    return finalColor;
}

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec3 color = simulateRaindrop(uv, iResolution);

    fragColor = vec4(color, 1.0);
}