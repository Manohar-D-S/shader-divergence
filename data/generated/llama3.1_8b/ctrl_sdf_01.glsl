void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    // Rotation
    vec2 center = vec2(0.0, 0.0);
    vec2 offset = vec2(sin(iTime), cos(iTime));
    uv += offset;

    // Raymarching
    vec3 ro = vec3(center, 0.0);
    vec3 rd = normalize(vec3(uv, 1.0));
    float t = 0.0;
    float minDist = 0.0;
    float maxDist = 10.0;
    vec3 pos = ro;
    vec3 nor = vec3(0.0, 0.0, 1.0);

    for (int i = 0; i < 64; i++) {
        // Distance function
        float dist = distance(pos, nor);
        if (dist < minDist) {
            minDist = dist;
        }
        if (dist > maxDist) {
            break;
        }

        // Intersection
        if (nor.x == 0.0 && nor.y == 0.0 && nor.z == 0.0) {
            break;
        }

        // Normal
        nor = normalize(pos);

        // Position
        pos = ro + rd * t;
        t += 0.1;
    }

    // Lighting
    vec3 lightPos = vec3(0.0, 0.0, 5.0);
    vec3 lightDir = normalize(lightPos - pos);
    float diffuse = max(0.0, dot(nor, lightDir));
    float ambient = 0.1;
    float shadow = 0.0;

    // Soft shadows
    vec3 lightSample = lightPos + lightDir * 0.1;
    vec3 lightSamplePos = ro + rd * (t + 0.1);
    float lightSampleDist = distance(lightSamplePos, lightSample);
    if (lightSampleDist < 0.5) {
        shadow = 1.0;
    }

    // Color
    vec3 col = vec3(0.0, 0.0, 0.0);
    col += diffuse * 0.5;
    col += ambient * 0.5;
    col += shadow * 0.5;

    // Output
    fragColor = vec4(col, 1.0);
}