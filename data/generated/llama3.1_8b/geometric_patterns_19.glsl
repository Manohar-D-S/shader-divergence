void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset
    float t = iTime * 0.01;

    // Number of polygons
    int n = 10;

    // Polygon size
    float r = 1.0;

    // Polygon color
    vec3 col = vec3(1.0);

    // Draw polygons
    for (int i = 0; i < n; i++) {
        // Calculate polygon center
        vec2 c = vec2(0.5) + vec2(sin(t + i * 0.1), cos(t + i * 0.1)) * r;

        // Calculate polygon vertices
        vec2 v1 = vec2(c.x + sin(i * 0.1) * r, c.y + cos(i * 0.1) * r);
        vec2 v2 = vec2(c.x + sin(i * 0.1 + 1.57) * r, c.y + cos(i * 0.1 + 1.57) * r);
        vec2 v3 = vec2(c.x + sin(i * 0.1 + 3.14) * r, c.y + cos(i * 0.1 + 3.14) * r);
        vec2 v4 = vec2(c.x + sin(i * 0.1 + 4.71) * r, c.y + cos(i * 0.1 + 4.71) * r);

        // Draw polygon
        if (dist(uv, v1) < 0.01 || dist(uv, v2) < 0.01 || dist(uv, v3) < 0.01 || dist(uv, v4) < 0.01) {
            col = vec3(0.0);
        }
    }

    // Output
    fragColor = vec4(col, 1.0);
}