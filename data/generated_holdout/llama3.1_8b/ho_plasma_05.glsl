void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float time = iTime * 0.1;

    // Interference pattern
    float p = sin((uv.x + time) * 12.0) * sin((uv.y + time) * 12.0);

    // Plasma colors
    vec3 c1 = vec3(1.0, 0.0, 0.0); // Red
    vec3 c2 = vec3(0.0, 1.0, 0.0); // Green
    vec3 c3 = vec3(0.0, 0.0, 1.0); // Blue

    // Interference pattern with multiple colors
    float r = sin((uv.x + time) * 12.0 + 0.0) * 0.5 + 0.5;
    float g = sin((uv.x + time) * 12.0 + 2.0) * 0.5 + 0.5;
    float b = sin((uv.x + time) * 12.0 + 4.0) * 0.5 + 0.5;

    // Mix colors based on interference pattern
    vec3 col = mix(c1, c2, r) + mix(c2, c3, g) + mix(c3, c1, b);

    // Output color
    fragColor = vec4(col, 1.0);
}