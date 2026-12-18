void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Raymarch parameters
    float marchStep = 0.1;
    float maxDistance = 100.0;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv*2.0-1.0, 1.0));

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, -5.0);

    // Raymarch
    float t = 0.0;
    for (int i = 0; i < 64; i++) {
        vec3 pos = rayOrigin + rayDir * t;
        float dist = length(pos);

        // Check for sphere intersection
        if (dist < 1.0) {
            // If we hit the sphere, exit the loop
            break;
        }

        // If we didn't hit the sphere, move the ray forward
        t += marchStep;
        if (t > maxDistance) {
            // If we hit the max distance, exit the loop
            break;
        }
    }

    // Color the scene
    vec3 col = vec3(0.0);
    if (t < maxDistance) {
        // If we hit the sphere, color it
        col = vec3(1.0, 0.0, 0.0);
    } else {
        // If we didn't hit the sphere, color the background
        col = vec3(0.2, 0.2, 0.2);
    }

    // Output the final color
    fragColor = vec4(col, 1.0);
}