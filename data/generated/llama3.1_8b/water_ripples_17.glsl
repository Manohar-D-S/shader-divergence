// Shimmering Pool Shader

// Input variables
uniform vec2 iResolution; // Resolution of the output image
uniform float iTime; // Time in seconds

// Main function
void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Shift the UV coordinates to create a sense of movement
    uv += sin(iTime * 10.0) * 0.1;

    // Calculate the distance from the center of the image
    float dist = length(uv - 0.5);

    // Calculate the caustics effect
    float caustics = sin(dist * 10.0) * 0.5 + 0.5;

    // Calculate the shimmering effect
    float shimmer = sin(uv.x * 10.0 + iTime * 2.0) * 0.5 + 0.5;

    // Combine the caustics and shimmering effects
    vec3 col = vec3(caustics * shimmer);

    // Output the final color
    fragColor = vec4(col, 1.0);
}