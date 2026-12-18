void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    vec2 offset = vec2(sin(iTime), cos(iTime));
    vec2 pos = uv - center + offset;

    float dist = length(pos);
    float cloud = smoothstep(0.1, 0.5, dist);
    cloud = pow(cloud, 2.0);

    vec3 col = vec3(1.0, 1.0, 1.0);
    col *= cloud;

    vec3 sunPos = vec3(0.5, 0.5, 0.5);
    vec3 lightDir = normalize(sunPos - pos);
    col *= pow(max(0.0, dot(lightDir, vec3(0.0, 1.0, 0.0))), 10.0);

    fragColor = vec4(col, 1.0);
}