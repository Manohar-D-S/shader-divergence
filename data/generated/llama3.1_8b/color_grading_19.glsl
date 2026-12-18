void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Gradients
    vec3 c0 = vec3(0.5, 0.2, 0.1);
    vec3 c1 = vec3(0.7, 0.4, 0.2);
    vec3 c2 = vec3(0.2, 0.5, 0.8);
    vec3 c3 = vec3(0.9, 0.1, 0.3);

    // Bloom-like glow
    float glow = sin(t * 10.0) * 0.1;

    // Animated pattern
    vec3 col = mix(c0, c1, sin(uv.x * 10.0 + t * 0.1));
    col = mix(col, c2, sin(uv.y * 10.0 + t * 0.2));
    col = mix(col, c3, sin(uv.x * 10.0 + t * 0.3));

    // Apply bloom-like glow
    col += glow * (col * 0.5 + 0.5);

    // Output
    fragColor = vec4(col, 1.0);
}