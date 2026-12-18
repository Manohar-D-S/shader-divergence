void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 color = vec3(uv, 0.5) + 0.5 * sin(iTime + uv.xyx + vec3(0.0, 2.0, 4.0));

    // Convert to linear color space
    color = color * color;

    // Filmic tonemapping
    color = color / (color + vec3(1.0));

    // Clamp to [0, 1]
    color = clamp(color, 0.0, 1.0);

    // Output to screen
    fragColor = vec4(color, 1.0);
}