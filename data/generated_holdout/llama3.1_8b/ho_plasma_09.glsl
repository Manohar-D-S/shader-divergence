void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    float t = iTime * 0.1;
    float r = sin(t + uv.x * 10.0);
    float g = sin(t + uv.y * 10.0);
    float b = sin(t + (uv.x + uv.y) * 10.0);

    col = vec3(r, g, b);

    col = col * 0.5 + 0.5;
    col = pow(col, vec3(2.0));

    col = col * 0.5 + 0.5;

    fragColor = vec4(col, 1.0);
}