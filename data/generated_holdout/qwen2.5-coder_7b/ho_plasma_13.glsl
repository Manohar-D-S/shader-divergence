void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 color = vec3(0.0);

    // Interference pattern
    float t = iTime * 0.5;
    float scale = 10.0;
    float freq = 10.0;

    // Red channel
    color.r = sin(scale * uv.x * freq + t) * 0.5 + 0.5;
    color.r = sin(scale * uv.y * freq + t) * 0.5 + 0.5;
    color.r = sin(scale * (uv.x + uv.y) * freq + t) * 0.5 + 0.5;

    // Green channel
    color.g = sin(scale * uv.x * freq + t + 2.0) * 0.5 + 0.5;
    color.g = sin(scale * uv.y * freq + t + 2.0) * 0.5 + 0.5;
    color.g = sin(scale * (uv.x + uv.y) * freq + t + 2.0) * 0.5 + 0.5;

    // Blue channel
    color.b = sin(scale * uv.x * freq + t + 4.0) * 0.5 + 0.5;
    color.b = sin(scale * uv.y * freq + t + 4.0) * 0.5 + 0.5;
    color.b = sin(scale * (uv.x + uv.y) * freq + t + 4.0) * 0.5 + 0.5;

    // Combine and output
    fragColor = vec4(color, 1.0);
}