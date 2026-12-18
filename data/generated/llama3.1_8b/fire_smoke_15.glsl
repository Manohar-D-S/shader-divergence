void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime * 0.1; // Scale time to make animation slower
    vec2 res = iResolution.xy;

    // Smoke density
    float smokeDensity = 0.5 + sin((uv.x + time) * 10.0) * 0.2;

    // Ember color
    vec3 emberColor = vec3(1.0, 0.5, 0.2) + vec3(0.1, 0.1, 0.1) * sin((uv.y + time) * 5.0);

    // Combine ember and smoke
    vec3 color = mix(emberColor, vec3(0.5, 0.5, 0.5), smokeDensity);

    // Add glow effect
    color += vec3(0.2, 0.2, 0.2) * pow(max(0.0, dot(color, vec3(0.2126, 0.7152, 0.0722)) - 0.5), 16.0);

    // Output to screen
    fragColor = vec4(color, 1.0);
}