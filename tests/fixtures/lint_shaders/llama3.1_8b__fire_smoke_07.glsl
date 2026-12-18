void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Smoke density
    float smokeDensity = sin(uv.x * 10.0 + t) * 0.5 + 0.5;

    // Ember color
    vec3 emberColor = vec3(1.0, 0.5, 0.2);

    // Smoke color
    vec3 smokeColor = vec3(0.5, 0.2, 0.1);

    // Combine ember and smoke colors
    vec3 color = mix(emberColor, smokeColor, smokeDensity);

    // Add glow effect
    color += vec3(0.1, 0.1, 0.1) * (1.0 - smoothstep(0.0, 0.1, length(uv - 0.5)));

    // Output the final color
    fragColor = vec4(color, 1.0);
}