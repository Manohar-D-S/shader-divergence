void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Animation parameters
    float t = iTime * 0.5;

    // Color grading
    col += sin(uv.x * 10.0 + t) * 0.5 + 0.5;
    col += cos(uv.y * 10.0 + t) * 0.5 + 0.5;
    col = pow(col, vec3(1.0 / 2.2)); // Gamma correction

    // Bloom effect
    vec2 offset = vec2(1.0 / iResolution.x, 1.0 / iResolution.y);
    vec3 bloom = vec3(0.0);
    bloom += col * 0.2;
    bloom += texture2D(iChannel0, uv + offset * 2.0).rgb * 0.1;
    bloom += texture2D(iChannel0, uv - offset * 2.0).rgb * 0.1;
    bloom += texture2D(iChannel0, uv + offset * vec2(1.0, -1.0)).rgb * 0.1;
    bloom += texture2D(iChannel0, uv - offset * vec2(1.0, -1.0)).rgb * 0.1;
    bloom = pow(bloom, vec3(1.0 / 2.2)); // Gamma correction

    // Combine color and bloom
    fragColor = vec4(col + bloom, 1.0);
}