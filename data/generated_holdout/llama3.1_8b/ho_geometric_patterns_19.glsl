void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset
    float t = iTime * 0.1;

    // Polygon parameters
    float numSides = 6.0;
    float radius = 0.5;
    float offset = 0.0;

    // Calculate polygon vertices
    vec2 center = vec2(0.5, 0.5);
    vec2 vertex = center + vec2(cos(t + offset), sin(t + offset)) * radius;
    vec2 prevVertex = center + vec2(cos(t + offset - 2.0 * 3.14159 / numSides), sin(t + offset - 2.0 * 3.14159 / numSides)) * radius;

    // Draw polygon
    float dist = length((uv - vertex) * (numSides - 1.0));
    float prevDist = length((uv - prevVertex) * (numSides - 1.0));
    float alpha = smoothstep(0.0, 0.1, dist - prevDist);

    // Op-art effect
    vec3 col = vec3(0.0);
    if (dist < radius) {
        col = vec3(1.0);
    } else if (dist < radius + 0.1) {
        col = vec3(0.0, 1.0, 0.0);
    } else if (dist < radius + 0.2) {
        col = vec3(1.0, 0.0, 0.0);
    }

    // Output
    fragColor = vec4(col, 1.0) * alpha;
}