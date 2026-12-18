void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Convert to [-1, 1] range

    // Time-based parameters
    float time = iTime * 0.5; // Adjust speed of rain

    // Water surface parameters
    float waterHeight = 0.1; // Height of the water surface
    float waterWidth = 0.2; // Width of the water surface

    // Calculate the distance from the center
    float dist = length(uv);

    // Create a wave pattern
    float wave = sin(dist * 10.0 + time) * 0.05;

    // Create raindrop effect
    float raindrop = smoothstep(0.0, 0.1, abs(uv.y + wave - waterHeight));

    // Create a ripple effect
    float ripple = smoothstep(0.0, 0.1, abs(uv.y + wave - waterHeight - sin(time * 2.0) * 0.05));

    // Combine effects
    float finalColor = raindrop + ripple;

    // Set the fragment color
    fragColor = vec4(vec3(finalColor), 1.0);
}