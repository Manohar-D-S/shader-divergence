void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Color gradient
    vec3 col = mix(vec3(0.5, 0.2, 0.1), vec3(0.9, 0.7, 0.5), sin(uv.x * 10.0 + t));
    col = mix(col, vec3(0.2, 0.5, 0.9), sin(uv.y * 10.0 + t));

    // Soft bloom glow
    float glow = smoothstep(0.0, 0.1, length(uv - 0.5));
    col += vec3(0.2, 0.2, 0.2) * glow;

    // Output color
    fragColor = vec4(col, 1.0);
}