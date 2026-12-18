// Shadertoy-compatible GLSL shader

// Input variables
uniform float iTime;
uniform vec2 iResolution;

// Constants
const float PI = 3.1415926535897932384626433832795028841971693993751058209749445923078164062862089986280348253421170679;
const float CLOUD_HEIGHT = 0.5;
const float CLOUD_SPEED = 0.01;

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized coordinates
    vec2 uv = fragCoord / iResolution.xy;

    // Time-based offset
    float t = iTime * CLOUD_SPEED;

    // Cloud height and width
    float cloudHeight = CLOUD_HEIGHT * sin(t + uv.x * 10.0);
    float cloudWidth = 0.1 * sin(t + uv.y * 10.0);

    // Cloud density
    float density = 0.5 + 0.5 * sin(t + uv.x * 10.0);

    // Cloud color
    vec3 cloudColor = vec3(0.5, 0.5, 0.5) * density;

    // Background color
    vec3 backgroundColor = vec3(0.0, 0.0, 0.0);

    // Final color
    vec3 finalColor = mix(backgroundColor, cloudColor, cloudHeight);

    // Output color
    fragColor = vec4(finalColor, 1.0);
}