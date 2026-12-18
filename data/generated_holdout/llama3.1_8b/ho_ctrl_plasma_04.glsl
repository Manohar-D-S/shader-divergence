// Shadertoy-compatible GLSL shader

// Input variables
uniform vec2 iResolution; // resolution of the output image
uniform float iTime; // time in seconds

// Main entry point
void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to iResolution)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for pulsing effect
    float t = iTime * 0.1;

    // Calculate sine wave frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Calculate sine wave value
    float sinVal = sin((uv.x + t) * freq) * amp;

    // Calculate plasma field value
    float plasma = sin((uv.y + t) * freq) * amp;

    // Combine sine wave and plasma field values
    float value = sinVal + plasma;

    // Color the plasma field
    vec3 col = vec3(value);

    // Output the final color
    fragColor = vec4(col, 1.0);
}