void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Torus parameters
    vec2 center = vec2(0.5, 0.5);
    float majorRadius = 0.4;
    float minorRadius = 0.2;

    // Raymarching parameters
    float maxDistance = 10.0;
    float stepSize = 0.01;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv - center, 1.0));

    // Ray origin
    vec3 rayOrigin = vec3(center, 0.0);

    // Raymarching loop
    float t = 0.0;
    for (int i = 0; i < 128; i++) {
        // Calculate point on torus
        vec3 point = rayOrigin + t * rayDir;
        float r = length(point.xz) - majorRadius;
        float s = length(point.xy) - minorRadius;

        // Check if point is inside torus
        if (r * r + s * s <= (majorRadius * majorRadius - minorRadius * minorRadius)) {
            // Calculate normal
            vec3 normal = normalize(vec3(r * point.x, s * point.y, point.z));

            // Calculate lighting
            vec3 lightDir = normalize(vec3(0.0, 0.0, 1.0));
            float diffuse = max(0.0, dot(normal, lightDir));
            float specular = pow(max(0.0, dot(normalize(rayDir), lightDir)), 16.0);
            float ambient = 0.1;

            // Calculate final color
            vec3 color = vec3(diffuse, diffuse, diffuse) * 0.5 + vec3(specular, specular, specular) * 0.5 + vec3(ambient, ambient, ambient);
            color = color * 0.5 + 0.5;

            // Output color
            fragColor = vec4(color, 1.0);
            return;
        }

        // Increment distance
        t += stepSize;
        if (t > maxDistance) {
            break;
        }
    }

    // If no intersection found, output black
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}