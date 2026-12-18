// Shimmering Pool Shader

// Uniforms
uniform vec2 iResolution; // resolution of the current screen, in pixels
uniform float iTime; // shader playback time (in seconds)

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Scale and translate the UV coordinates to fit the pool surface
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Calculate the distance from the center of the pool
    float dist = length(uv);

    // Calculate the caustic pattern
    float caustic = sin((dist * 10.0 + iTime) * 0.1) * 0.5 + 0.5;

    // Calculate the shimmering effect
    float shimmer = sin((uv.x * 10.0 + iTime) * 0.1) * 0.5 + 0.5;

    // Combine the caustic and shimmering effects
    float effect = caustic * shimmer;

    // Calculate the final color
    vec3 col = vec3(effect);

    // Output the final color
    fragColor = vec4(col, 1.0);
}