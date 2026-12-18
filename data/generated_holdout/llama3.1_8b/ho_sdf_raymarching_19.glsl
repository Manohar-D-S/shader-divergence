void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Metaball parameters
    vec3 center = vec3(0.5, 0.5, 0.0);
    vec3 offset = vec3(0.0, 0.0, 0.0);
    float radius = 0.2;
    float strength = 0.5;

    // Calculate distance to metaball
    float d = length(uv - center) - radius;

    // Merge multiple metaballs
    float sum = 0.0;
    for (int i = 0; i < 10; i++) {
        offset = vec3(sin(t + float(i)) * 0.1, cos(t + float(i)) * 0.1, 0.0);
        d = length(uv - (center + offset)) - radius;
        sum += smoothstep(0.0, 1.0, d);
    }

    // Raymarch
    float depth = 0.0;
    for (int i = 0; i < 64; i++) {
        depth += 0.015;
        sum += smoothstep(0.0, 1.0, d);
        d = length(uv - (center + offset)) - radius;
    }

    // Color
    vec3 col = vec3(0.0);
    col += vec3(1.0, 0.0, 0.0) * sum * strength;
    col += vec3(0.0, 1.0, 0.0) * (1.0 - sum) * strength;

    // Output
    fragColor = vec4(col, 1.0);
}