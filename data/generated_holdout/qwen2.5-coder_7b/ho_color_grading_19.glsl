void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float t = iTime * 0.5;
    vec3 col = vec3(0.0);

    // Color grading pattern
    for (int i = 0; i < 10; i++)
    {
        float angle = float(i) * 0.3141592653589793;
        vec2 p = uv + vec2(cos(angle), sin(angle)) * sin(t + float(i) * 0.1) * 0.1;
        p = abs(p) / length(p);
        col += vec3(1.0 - p.x, 1.0 - p.y, 1.0 - p.x * p.y) * 0.5;
    }

    // Soft bloom glow
    vec3 bloom = vec3(0.0);
    for (float r = 0.0; r < 0.1; r += 0.01)
    {
        vec2 p = uv + r * vec2(cos(t), sin(t));
        p = abs(p) / length(p);
        bloom += vec3(1.0 - p.x, 1.0 - p.y, 1.0 - p.x * p.y) * 0.5;
    }
    bloom = pow(bloom, vec3(1.0 / 2.2));

    // Final color
    col = pow(col, vec3(1.0 / 2.2));
    col += bloom * 0.5;

    // Output the final color
    fragColor = vec4(col, 1.0);
}