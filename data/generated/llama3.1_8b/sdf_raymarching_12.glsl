void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Raymarch parameters
    float marchStep = 0.1;
    float maxDist = 100.0;

    // Ray origin
    vec3 ro = vec3(0.0, 0.0, -5.0);

    // Ray direction
    vec3 rd = normalize(vec3(uv, 1.0));

    // Raymarch
    float tCur = 0.0;
    float tMax = maxDist;
    vec3 p = ro;
    for (int i = 0; i < 128; i++) {
        // Calculate distance to sphere
        float dist = length(p - vec3(0.0, 0.0, 0.0)) - 1.0;

        // If distance is negative, we're inside the sphere
        if (dist < 0.0) {
            // Calculate intersection point
            vec3 hit = p + rd * dist;
            // If intersection point is within bounds, we're done
            if (length(hit - ro) < maxDist) {
                break;
            }
        }

        // Move along ray
        p += rd * marchStep;
        tCur += marchStep;

        // If we've reached the max distance, we're done
        if (tCur > tMax) {
            break;
        }
    }

    // Color
    if (tCur < tMax) {
        // Inside the sphere
        fragColor = vec4(1.0, 0.0, 0.0, 1.0);
    } else {
        // Outside the sphere
        fragColor = vec4(0.0, 0.0, 1.0, 1.0);
    }
}