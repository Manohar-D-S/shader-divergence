void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Animation parameters
    float a = sin(t + uv.x * 10.0);
    float b = cos(t + uv.y * 10.0);

    // Color grading
    vec3 col = vec3(
        sin(a + uv.x * 10.0) * 0.5 + 0.5,
        sin(b + uv.y * 10.0) * 0.5 + 0.5,
        sin(a + b + uv.x * 10.0 + uv.y * 10.0) * 0.5 + 0.5
    );

    // Bloom
    float bloom = smoothstep(0.0, 0.1, length(col - vec3(0.5, 0.5, 0.5)));

    // Final color
    col = mix(col, vec3(0.5, 0.5, 0.5) + vec3(0.1, 0.1, 0.1) * bloom, 0.5);

    // Output
    fragColor = vec4(col, 1.0);
}