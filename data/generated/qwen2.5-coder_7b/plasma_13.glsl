void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Interference pattern
    float t = iTime * 0.5;
    float f = 10.0;
    float a = 0.5;
    float b = 0.3;
    float c = 0.2;

    col += sin(f * (uv.x + t) * a) * cos(f * (uv.y + t) * b) * vec3(1.0, 0.0, 0.0);
    col += cos(f * (uv.x + t) * b) * sin(f * (uv.y + t) * a) * vec3(0.0, 1.0, 0.0);
    col += sin(f * (uv.x + t) * c) * cos(f * (uv.y + t) * a) * vec3(0.0, 0.0, 1.0);

    // Brightness and contrast
    col = mix(vec3(0.5), col, 0.5);
    col = clamp(col, 0.0, 1.0);

    // Output to screen
    fragColor = vec4(col, 1.0);
}