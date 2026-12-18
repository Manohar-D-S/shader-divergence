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

    // Interference pattern 1
    float pattern1 = sin(scale * (uv.x + uv.y + t * freq)) * 0.5 + 0.5;
    color += pattern1 * vec3(1.0, 0.0, 0.0);

    // Interference pattern 2
    float pattern2 = cos(scale * (uv.x - uv.y + t * freq)) * 0.5 + 0.5;
    color += pattern2 * vec3(0.0, 1.0, 0.0);

    // Interference pattern 3
    float pattern3 = sin(scale * (uv.x + uv.y - t * freq)) * 0.5 + 0.5;
    color += pattern3 * vec3(0.0, 0.0, 1.0);

    // Interference pattern 4
    float pattern4 = cos(scale * (uv.x - uv.y - t * freq)) * 0.5 + 0.5;
    color += pattern4 * vec3(1.0, 1.0, 0.0);

    // Interference pattern 5
    float pattern5 = sin(scale * (uv.x + uv.y + t * freq * 0.5)) * 0.5 + 0.5;
    color += pattern5 * vec3(1.0, 0.0, 1.0);

    // Interference pattern 6
    float pattern6 = cos(scale * (uv.x - uv.y + t * freq * 0.5)) * 0.5 + 0.5;
    color += pattern6 * vec3(0.0, 1.0, 1.0);

    // Normalize color
    color = clamp(color, 0.0, 1.0);

    // Output to screen
    fragColor = vec4(color, 1.0);
}