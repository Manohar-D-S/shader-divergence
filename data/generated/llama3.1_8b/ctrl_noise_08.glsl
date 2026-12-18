// Main shader for fractal-noise clouds

// Input variables
uniform float iTime; // time in seconds
uniform vec2 iResolution; // resolution of the screen

// Output variable
out vec4 fragColor;

// Constants
const float PI = 3.14159265358979323846;
const float OCTAVES = 6.0; // number of octaves for noise
const float FREQUENCY = 10.0; // frequency of noise
const float AMPLITUDE = 0.5; // amplitude of noise
const float SPEED = 0.1; // speed of clouds

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * SPEED;

    // Fractal noise function
    float noise(vec2 p) {
        float freq = 1.0;
        float amp = 1.0;
        float sum = 0.0;
        for (int i = 0; i < int(OCTAVES); i++) {
            sum += amp * sin(freq * p.x + t) * sin(freq * p.y + t);
            freq *= 2.0;
            amp *= 0.5;
        }
        return sum;
    }

    // Calculate noise value
    float n = noise(uv * FREQUENCY);

    // Map noise value to color
    vec3 col = vec3(n * 0.5 + 0.5, n * 0.5 + 0.5, n * 0.5 + 0.5);

    // Add some depth to the clouds
    float depth = length(uv * 2.0 - 1.0);
    col = mix(col, vec3(0.0), depth * 0.5);

    // Output color
    fragColor = vec4(col, 1.0);
}