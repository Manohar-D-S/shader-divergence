void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize pixel coordinates to [0,1]
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float time = iTime * 0.5;
    float flicker = sin(time * 10.0) * 0.1 + 0.9;

    // Create a radial gradient for the flame
    vec2 center = vec2(0.5, 0.5);
    float dist = length(uv - center);
    float flame = smoothstep(0.1, 0.3, dist) * flicker;

    // Add some noise for flickering effect
    float noise = fract(sin(dot(uv * 100.0, vec2(12.9898, 78.233))) * 43758.5453);
    flame += noise * 0.05;

    // Apply gamma correction
    flame = pow(flame, vec3(1.0 / 2.2));

    // Set the final color
    fragColor = vec4(vec3(flame), 1.0);
}