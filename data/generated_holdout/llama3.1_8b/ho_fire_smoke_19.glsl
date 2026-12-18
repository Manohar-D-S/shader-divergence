void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Smoke
    float smoke = sin((uv.x + t) * 10.0) * sin((uv.y + t) * 10.0);

    // Ember
    float ember = smoothstep(0.2, 0.5, length(uv - 0.5));

    // Combine smoke and ember
    float col = mix(smoke, ember, 0.5);

    // Color
    vec3 col3 = vec3(col, col, col);

    // Add some glow
    col3 += vec3(0.1, 0.1, 0.1) * smoothstep(0.0, 0.1, length(uv - 0.5));

    // Output
    fragColor = vec4(col3, 1.0);
}