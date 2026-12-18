void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Torus parameters
    vec2 c = vec2(0.5, 0.5);
    float r = 0.5;

    // Raymarch parameters
    float step = 0.1;
    float maxDist = 10.0;

    // Ray direction
    vec3 ro = vec3(0.0, 0.0, -5.0);
    vec3 rd = normalize(vec3(uv - c, 1.0));

    // Raymarch
    float t = 0.0;
    for (int i = 0; i < 128; i++) {
        vec3 pos = ro + rd * t;
        float dist = length(pos - c) - r;

        if (dist < 0.001) {
            // Lighting
            vec3 n = normalize(pos - c);
            vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
            float diff = max(0.0, dot(n, lightDir));
            vec3 col = vec3(diff);

            // Output
            fragColor = vec4(col, 1.0);
            return;
        }

        t += dist * step;
        if (t > maxDist) {
            break;
        }
    }

    // Background
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}