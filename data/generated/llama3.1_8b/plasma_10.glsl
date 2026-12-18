// Swirling Rainbow Plasma Shader

// Uniforms
uniform vec2 iResolution; // resolution of the current screen, in pixels
uniform float iTime; // shader playback time in seconds

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for the plasma effect
    float t = iTime * 0.1;

    // Swirling pattern
    float swirl = sin((uv.x + t) * 10.0) * sin((uv.y + t) * 10.0);

    // Color calculation
    vec3 col = vec3(
        sin((uv.x + t) * 10.0 + swirl * 0.1) * 0.5 + 0.5,
        sin((uv.y + t) * 10.0 + swirl * 0.2) * 0.5 + 0.5,
        sin((uv.x + uv.y + t) * 10.0 + swirl * 0.3) * 0.5 + 0.5
    );

    // Output the final color
    fragColor = vec4(col, 1.0);
}