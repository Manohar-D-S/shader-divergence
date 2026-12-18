// Shadertoy-style GLSL shader for a raymarched rotating cube with soft shadows
// Inputs: iTime, iResolution

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float dist = 0.0;
    vec3 p = ro;

    vec3 lightPos = vec3(2.0, 2.0, -2.0);
    vec3 lightDir = normalize(lightPos - ro);

    float shadow = 1.0;

    for (int i = 0; i < 64; i++) {
        p = ro + rd * t;
        dist = length(p) - 1.0;
        t += dist * 0.5;

        if (dist < 0.001) {
            vec3 normal = normalize(vec3(p.x, p.y, p.z) - vec3(0.0, 0.0, 0.0));
            float diffuse = max(dot(normal, lightDir), 0.0);
            float shadowDist = length(lightPos - p);
            vec3 shadowRay = lightPos - p;
            float shadowDist2 = 0.0;
            for (int j = 0; j < 32; j++) {
                shadowDist2 += length(shadowRay) - 1.0;
                shadowRay += shadowRay / length(shadowRay);
                if (shadowDist2 < shadowDist) {
                    shadow = 0.5;
                    break;
                }
            }
            vec3 color = vec3(1.0, 0.5, 0.0) * diffuse * shadow;
            fragColor = vec4(color, 1.0);
            return;
        }
    }

    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}