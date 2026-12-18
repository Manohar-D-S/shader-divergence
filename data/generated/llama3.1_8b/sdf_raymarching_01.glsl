void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Rotation
    vec2 p = vec2(
        uv.x * 2.0 - 1.0,
        uv.y * 2.0 - 1.0
    );
    p = rotate(p, t);

    // Raymarching parameters
    float step = 0.1;
    float maxDist = 100.0;

    // Ray origin
    vec3 ro = vec3(0.0, 0.0, -5.0);

    // Ray direction
    vec3 rd = normalize(vec3(p, 1.0));

    // Raymarching loop
    float depth = 0.0;
    for (int i = 0; i < 128; i++) {
        // Distance to the cube
        float d = distance(ro, ro + rd * depth);

        // Intersection with the cube
        if (d < 0.001) {
            // Soft shadows
            float softness = 0.0;
            for (int j = 0; j < 10; j++) {
                vec3 pos = ro + rd * (depth + 0.01 * float(j));
                softness += 1.0 - saturate(0.1 / (d + 0.01 * float(j)));
            }
            softness /= 10.0;
            fragColor = vec4(softness, softness, softness, 1.0);
            return;
        }

        // Marching
        depth += d;
        if (depth > maxDist) {
            fragColor = vec4(0.0, 0.0, 0.0, 1.0);
            return;
        }
    }

    // Background color
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}

// Rotation function
vec2 rotate(vec2 p, float t) {
    return vec2(
        p.x * cos(t) - p.y * sin(t),
        p.x * sin(t) + p.y * cos(t)
    );
}