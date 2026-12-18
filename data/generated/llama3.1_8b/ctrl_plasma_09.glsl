uniform vec2 iResolution; // resolution of the current screen, in pixels
uniform float iTime; // shader playback time in seconds

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Basic noise function
    float noise(vec2 p) {
        return fract(sin(dot(p, vec2(12.9898, 4.1414))) * 43758.5453);
    }

    // Interference pattern
    float i = sin((uv.x + t) * 10.0) * sin((uv.y + t) * 10.0);

    // Color calculation
    vec3 col = vec3(
        noise(uv + vec2(t, 0.0)) * 0.5 + 0.5,
        noise(uv + vec2(0.0, t)) * 0.5 + 0.5,
        noise(uv + vec2(t, t)) * 0.5 + 0.5
    );

    // Interference pattern color
    col *= i;

    // Add some contrast and saturation
    col = col * 1.2 + 0.1;
    col = col * 1.2 + 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}