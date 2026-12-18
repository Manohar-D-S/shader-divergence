void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based flickering effect
    float flicker = sin(iTime * 10.0 + uv.x * 100.0 + uv.y * 100.0) * 0.5 + 0.5;

    // Color of the campfire
    vec3 fireColor = vec3(1.0, 0.5, 0.0) * flicker;

    // Brightness variation
    float brightness = sin(iTime * 5.0 + uv.x * 200.0 + uv.y * 200.0) * 0.5 + 0.5;
    fireColor *= brightness;

    // Add some glow around the fire
    float glow = smoothstep(0.4, 0.5, length(uv - vec2(0.5, 0.5)));
    fireColor += vec3(1.0, 0.8, 0.6) * glow * 0.5;

    // Final color
    fragColor = vec4(fireColor, 1.0);
}