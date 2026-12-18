void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    float t = iTime * 0.01;
    float a = sin(t + uv.x * 10.0);
    float b = sin(t + uv.y * 10.0);
    float c = sin(t + uv.x * 20.0);
    float d = sin(t + uv.y * 20.0);

    col += vec3(a * 0.5 + b * 0.3, a * 0.2 + b * 0.1, a * 0.1 + b * 0.05);
    col += vec3(c * 0.4 + d * 0.2, c * 0.2 + d * 0.1, c * 0.1 + d * 0.05);
    col += vec3(a * 0.2 + c * 0.1, a * 0.1 + c * 0.05, a * 0.05 + c * 0.02);

    col = pow(col, vec3(2.0));
    col = col * 0.5 + 0.5;

    fragColor = vec4(col, 1.0);
}