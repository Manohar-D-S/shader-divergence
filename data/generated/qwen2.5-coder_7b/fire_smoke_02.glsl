void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Flame parameters
    float time = iTime * 0.5;
    float scale = 10.0;
    float offset = 0.5;

    // Calculate flame intensity
    float intensity = sin(uv.x * scale + time) * cos(uv.y * scale + time) * 0.5 + 0.5;
    intensity = smoothstep(0.0, 1.0, intensity);

    // Add some color variation
    col.r = intensity * 0.8;
    col.g = intensity * 0.6;
    col.b = intensity * 0.4;

    // Add a bit of flicker
    col *= smoothstep(0.0, 1.0, sin(time * 10.0) * 0.5 + 0.5);

    // Output to screen
    fragColor = vec4(col, 1.0);
}