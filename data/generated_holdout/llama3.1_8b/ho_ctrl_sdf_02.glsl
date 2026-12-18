void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    vec3 rayOrigin = vec3(0.0, 0.0, -5.0);
    vec3 rayDirection = normalize(vec3(uv, 1.0));

    float t = 0.0;
    vec3 point = rayOrigin;
    vec3 normal = vec3(0.0);

    for (int i = 0; i < 64; i++) {
        // Calculate distance to torus
        float d = length(point.xz) - 1.0;
        if (d < 0.001) {
            // Hit torus
            normal = normalize(vec3(point.xz, 1.0));
            break;
        }

        // March along ray
        t += d;
        point = rayOrigin + t * rayDirection;
    }

    // Basic shading
    vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
    float diffuse = max(0.0, dot(normal, lightDir));
    vec3 color = vec3(diffuse);

    // Add some ambient light
    color += vec3(0.1);

    // Output color
    fragColor = vec4(color, 1.0);
}