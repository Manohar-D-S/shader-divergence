void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Spiral parameters
    float r = length(uv) * 10.0;
    float a = atan(uv.y, uv.x) + t * 0.1;

    // Plasma parameters
    float f = sin(r * 0.1 + t * 0.01) * 0.5 + 0.5;
    float c = sin(a * 10.0 + t * 0.1) * 0.5 + 0.5;

    // Color calculation
    vec3 col = vec3(
        sin(c * 12.0 + t * 0.01) * 0.5 + 0.5,
        sin(c * 13.0 + t * 0.01) * 0.5 + 0.5,
        sin(c * 14.0 + t * 0.01) * 0.5 + 0.5
    );

    // Apply plasma effect
    col = col * (1.0 + f * 0.5);

    // Output
    fragColor = vec4(col, 1.0);
}