void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Rotate the cube
    uv = uv * 2.0 - 1.0;
    uv.x *= sin(iTime * 0.1);
    uv.y *= cos(iTime * 0.1);

    // Raymarch parameters
    vec3 rayOrigin = vec3(0.0);
    vec3 rayDirection = normalize(vec3(uv, 1.0));
    float rayLength = 0.0;
    float maxDistance = 100.0;

    // Soft shadowing parameters
    float shadowBias = 0.01;
    float shadowRange = 10.0;

    // Raymarch loop
    for (int i = 0; i < 64; i++) {
        // Calculate the current point
        vec3 point = rayOrigin + rayDirection * rayLength;

        // Check for intersection with the cube
        if (abs(point.x) < 1.0 && abs(point.y) < 1.0 && abs(point.z) < 1.0) {
            // Calculate the distance to the cube
            float distance = length(point);

            // Check for soft shadowing
            if (distance < maxDistance) {
                // Calculate the shadow factor
                float shadowFactor = 1.0;
                vec3 lightDirection = normalize(vec3(0.0, 0.0, 1.0));
                vec3 lightPoint = point + lightDirection * shadowRange;
                if (length(lightPoint) < maxDistance) {
                    shadowFactor = 0.5;
                }

                // Output the final color
                fragColor = vec4(shadowFactor, 0.0, 0.0, 1.0);
                return;
            }
        }

        // Increment the ray length
        rayLength += 0.1;
    }

    // Output the background color
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}