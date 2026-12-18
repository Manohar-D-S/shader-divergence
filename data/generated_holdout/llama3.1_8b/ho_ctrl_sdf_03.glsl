#define PI 3.14159265359

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // metaball parameters
    vec3 center = vec3(0.5, 0.5, 0.0);
    vec3 radius = vec3(0.2, 0.2, 0.0);
    float strength = 1.0;
    float threshold = 0.1;

    // raymarch parameters
    float marchStep = 0.1;
    float maxDistance = 10.0;

    // ray direction
    vec3 rayDir = normalize(vec3(uv, 1.0));

    // ray origin
    vec3 rayOrigin = vec3(0.0);

    // distance to current point
    float dist = 0.0;

    // loop through raymarch steps
    for (int i = 0; i < 128; i++) {
        // calculate current point
        vec3 point = rayOrigin + rayDir * dist;

        // calculate distance to metaball
        float d = length(point - center);

        // check if point is inside metaball
        if (d < radius.x) {
            // calculate color based on distance and strength
            col = vec3(sin(d * 10.0) * 0.5 + 0.5, sin((d + 0.1) * 10.0) * 0.5 + 0.5, sin((d + 0.2) * 10.0) * 0.5 + 0.5);
            col *= strength;
        }

        // check if we've reached max distance
        if (dist > maxDistance) {
            break;
        }

        // increment distance
        dist += marchStep;
    }

    // output color
    fragColor = vec4(col, 1.0);
}