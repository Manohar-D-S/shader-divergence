void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Sine wave plasma effect
    float t = iTime * 0.5;
    float scale = 10.0;
    float freq = 2.0;

    // Generate plasma effect
    col.r = sin(uv.x * scale + t * freq) * 0.5 + 0.5;
    col.g = sin(uv.y * scale + t * freq) * 0.5 + 0.5;
    col.b = sin(uv.x * scale + uv.y * scale + t * freq) * 0.5 + 0.5;

    // Add some color variation
    col = mix(col, vec3(1.0, 0.0, 0.0), sin(t * 0.5) * 0.5 + 0.5);
    col = mix(col, vec3(0.0, 1.0, 0.0), cos(t * 0.5) * 0.5 + 0.5);
    col = mix(col, vec3(0.0, 0.0, 1.0), sin(t * 0.75) * 0.5 + 0.5);

    // Output to screen
    fragColor = vec4(col, 1.0);
}