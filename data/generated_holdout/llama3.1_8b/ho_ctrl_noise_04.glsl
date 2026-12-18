// Shadertoy-compatible GLSL shader

// Input variables
uniform vec2 iResolution; // resolution of the output image
uniform float iTime; // current time in seconds

// Constants
const float OCTAVES = 6.0; // number of octaves for FBM
const float GAIN = 10.0; // gain for FBM
const float FREQUENCY = 0.01; // frequency for FBM
const float AMPLITUDE = 0.5; // amplitude for FBM

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Drift the FBM with time
    float drift = sin(iTime * 0.1) * 0.1;

    // FBM function
    float fbm(vec2 p)
    {
        float result = 0.0;
        float amplitude = 1.0;
        for (int i = 0; i < int(OCTAVES); i++)
        {
            result += amplitude * sin(p.x * FREQUENCY + iTime * drift) * sin(p.y * FREQUENCY + iTime * drift);
            amplitude *= GAIN;
            p *= 2.0;
        }
        return result;
    }

    // Calculate FBM value at current position
    vec2 p = uv * 10.0; // scale up to get more detail
    float cloud = fbm(p);

    // Color the cloud
    vec3 col = vec3(0.5, 0.5, 0.5); // base color
    col += vec3(0.5, 0.5, 0.5) * (cloud + 1.0) * 0.5; // add some white to make it brighter

    // Output the final color
    fragColor = vec4(col, 1.0);
}