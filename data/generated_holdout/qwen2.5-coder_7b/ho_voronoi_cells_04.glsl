// Shadertoy-compatible GLSL shader for animated Voronoi cells
// By Qwen, created by Alibaba Cloud

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]
    uv.x *= iResolution.x / iResolution.y; // Aspect ratio correction

    float time = iTime * 0.5; // Adjust speed of animation
    vec2 offset = vec2(sin(time), cos(time)) * 0.1; // Oscillating offset

    // Generate random points for Voronoi cells
    vec2 randomPoints[100];
    for (int i = 0; i < 100; i++) {
        randomPoints[i] = fract(sin(vec2(i, i) * 123.456) * 10000.0);
    }

    // Find the nearest random point
    float minDist = 1.0;
    for (int i = 0; i < 100; i++) {
        vec2 point = randomPoints[i] * 2.0 - 1.0;
        point.x *= iResolution.x / iResolution.y; // Aspect ratio correction
        point += offset;
        float dist = length(uv - point);
        if (dist < minDist) {
            minDist = dist;
        }
    }

    // Calculate Voronoi cell color
    vec3 color = vec3(0.0);
    if (minDist < 0.01) {
        color = vec3(1.0, 0.0, 0.0); // Red for close points
    } else if (minDist < 0.02) {
        color = vec3(0.0, 1.0, 0.0); // Green for medium points
    } else {
        color = vec3(0.0, 0.0, 1.0); // Blue for far points
    }

    // Apply brightness based on distance
    color *= 1.0 - minDist * 10.0;

    // Output the final color
    fragColor = vec4(color, 1.0);
}