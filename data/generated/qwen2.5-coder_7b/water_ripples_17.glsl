// Shadertoy inputs
uniform float iTime; // Time in seconds since shader start
uniform vec2 iResolution; // Resolution of the output image

// Main function to output the color
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;

    // Time-based animation
    float t = iTime * 0.5;

    // Caustics effect
    float caustics = sin(uv.x * 10.0 + t) * cos(uv.y * 10.0 + t) * 0.5 + 0.5;

    // Shimmering effect
    float shimmer = sin(uv.x * 20.0 + t * 2.0) * cos(uv.y * 20.0 + t * 2.0) * 0.5 + 0.5;

    // Combine caustics and shimmering effects
    vec3 color = vec3(caustics + shimmer, caustics + shimmer, caustics + shimmer);

    // Output the final color
    fragColor = vec4(color, 1.0);
}