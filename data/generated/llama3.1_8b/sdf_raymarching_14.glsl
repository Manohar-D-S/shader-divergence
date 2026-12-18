void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Torus parameters
    float r = 0.5;
    float R = 1.0;

    // Raymarch parameters
    float marchSteps = 64.0;
    float marchDistance = 0.0;

    // Ray direction
    vec3 rayDir = vec3(uv, 1.0);

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, -R);

    // Marching loop
    for (int i = 0; i < int(marchSteps); i++) {
        // Calculate distance to torus
        float d = length(rayDir.xz) - r;
        float q = length(rayDir.xy);

        // Check if we're inside the torus
        if (d < 0.0) {
            // Calculate distance to surface
            float dist = length(rayDir - vec3(q, 0.0, 0.0));

            // Check if we're close enough to surface
            if (dist < 0.001) {
                // Calculate normal
                vec3 normal = normalize(rayDir - vec3(q, 0.0, 0.0));

                // Calculate lighting
                vec3 lightDir = normalize(vec3(0.0, 0.0, 1.0));
                float light = max(0.0, dot(normal, lightDir));

                // Output color
                fragColor = vec4(vec3(light), 1.0);
                return;
            }
        }

        // Move ray forward
        marchDistance += dist;
        rayOrigin += rayDir * dist;
        rayDir = normalize(rayDir);
    }

    // If we didn't hit anything, output black
    fragColor = vec4(0.0);
}