void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec3 ray = normalize(vec3(uv*2.0-1.0, 0.0));
    vec3 ro = vec3(0.0, 0.0, -5.0);
    vec3 rd = ray;

    float t = 0.0;
    float tmax = 100.0;
    float tmin = 0.001;

    for (int i=0; i<128; i++) {
        vec3 pos = ro + rd * t;
        float dist = length(pos);

        if (dist > tmax) {
            break;
        }

        if (dist < tmin) {
            tmin = dist;
        }

        if (dist < 0.01) {
            vec3 nor = normalize(pos);
            vec3 col = vec3(1.0);
            col = col * 0.5 + nor * 0.5;
            col = col * 0.5 + 0.5;
            fragColor = vec4(col, 1.0);
            return;
        }

        t += dist;
    }

    vec3 nor = normalize(pos);
    vec3 col = vec3(0.0);
    col = col * 0.5 + nor * 0.5;
    col = col * 0.5 + 0.5;
    fragColor = vec4(col, 1.0);
}