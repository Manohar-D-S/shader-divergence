void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Scroll speed and frequency
    float scrollSpeed = 0.5;
    float frequency = 10.0;

    // Create a scrolling effect
    uv.x += iTime * scrollSpeed;

    // Create a neon effect using sine waves
    float sineWave = sin(uv.y * frequency + iTime * scrollSpeed) * 0.5 + 0.5;
    float sineWave2 = sin(uv.x * frequency + iTime * scrollSpeed) * 0.5 + 0.5;

    // Combine sine waves to create a tunnel effect
    float tunnelEffect = sineWave * sineWave2;

    // Create a neon color
    col = vec3(0.0, 1.0, 0.0) * tunnelEffect;

    // Add some glow to the tunnel
    col += vec3(0.0, 0.5, 1.0) * tunnelEffect * 0.5;

    // Output color
    fragColor = vec4(col, 1.0);
}