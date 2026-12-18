void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Interference pattern
    float t = iTime * 0.5;
    float scale = 10.0;
    float freq = 10.0;

    // Interference pattern 1
    col += sin(uv.x * scale + t * freq) * 0.5 + 0.5;
    col += sin(uv.y * scale + t * freq) * 0.5 + 0.5;

    // Interference pattern 2
    col += cos(uv.x * scale + t * freq) * 0.5 + 0.5;
    col += cos(uv.y * scale + t * freq) * 0.5 + 0.5;

    // Interference pattern 3
    col += sin(uv.x * scale * 2.0 + t * freq * 2.0) * 0.5 + 0.5;
    col += sin(uv.y * scale * 2.0 + t * freq * 2.0) * 0.5 + 0.5;

    // Interference pattern 4
    col += cos(uv.x * scale * 2.0 + t * freq * 2.0) * 0.5 + 0.5;
    col += cos(uv.y * scale * 2.0 + t * freq * 2.0) * 0.5 + 0.5;

    // Color manipulation
    col = pow(col, vec3(1.0 / 2.2)); // Gamma correction

    // Output the color
    fragColor = vec4(col, 1.0);
}