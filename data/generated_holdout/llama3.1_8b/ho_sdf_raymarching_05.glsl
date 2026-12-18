void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Rotate the cube
    vec2 p = uv * 2.0 - 1.0;
    float a = iTime * 0.1;
    p.x = cos(a) * p.x + sin(a) * p.y;
    p.y = -sin(a) * p.x + cos(a) * p.y;

    // Raymarch the cube
    float depth = 0.0;
    for (int i = 0; i < 64; i++) {
        vec3 q = vec3(p, depth);
        vec3 n = abs(q);
        if (n.x >= 1.0 || n.y >= 1.0 || n.z >= 1.0) {
            break;
        }
        depth += 0.1;
        q = q / (n + 1.0);
        p = q.xy;
    }

    // Soft shadowing
    float shadow = 0.0;
    for (int i = 0; i < 16; i++) {
        vec3 q = vec3(p, depth) + vec3(sin(i * 0.1), cos(i * 0.1), 0.0) * 0.1;
        vec3 n = abs(q);
        if (n.x >= 1.0 || n.y >= 1.0 || n.z >= 1.0) {
            shadow += 0.1;
        }
    }
    shadow /= 16.0;

    // Color
    vec3 col = vec3(1.0);
    col *= 1.0 - shadow;

    // Output
    fragColor = vec4(col, 1.0);
}