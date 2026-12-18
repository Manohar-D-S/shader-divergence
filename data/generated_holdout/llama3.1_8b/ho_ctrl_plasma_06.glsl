void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime * 0.1;
    vec2 res = iResolution.xy;

    // Calculate the spiral pattern
    float r = length(uv - 0.5);
    float a = atan(uv.y - 0.5, uv.x - 0.5);
    float t = time + a * 10.0;

    // Plasma pattern
    float p = sin(r * 10.0 + t) * 0.5 + 0.5;
    float c = sin(r * 20.0 + t) * 0.5 + 0.5;
    float d = sin(r * 30.0 + t) * 0.5 + 0.5;

    // Color calculation
    vec3 col = vec3(
        sin(p + c + d),
        sin(p + c - d),
        sin(p - c + d)
    );

    // Output the final color
    fragColor = vec4(col, 1.0);
}