void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Metaball parameters
    vec3 center1 = vec3(0.5, 0.5, 0.0) + vec3(sin(t), cos(t), 0.0) * 0.2;
    vec3 center2 = vec3(0.7, 0.3, 0.0) + vec3(sin(t + 0.5), cos(t + 0.5), 0.0) * 0.2;
    float radius1 = 0.1 + sin(t) * 0.1;
    float radius2 = 0.1 + sin(t + 0.5) * 0.1;

    // Raymarching parameters
    float maxDistance = 10.0;
    float stepSize = 0.1;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv, 1.0));

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, 0.0);

    // Raymarching loop
    float distance = 0.0;
    for (int i = 0; i < 128; i++) {
        // Distance to metaball 1
        float d1 = length(rayOrigin - center1) - radius1;

        // Distance to metaball 2
        float d2 = length(rayOrigin - center2) - radius2;

        // Total distance
        float d = min(d1, d2);

        // If we hit something, exit the loop
        if (d < 0.001) {
            break;
        }

        // Move the ray forward
        rayOrigin += rayDir * stepSize;
        distance += stepSize;
    }

    // If we didn't hit anything, set the color to black
    if (distance > maxDistance) {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    } else {
        // Color the metaball
        float f = smoothstep(0.0, 0.1, distance);
        fragColor = vec4(f, f, f, 1.0);
    }
}