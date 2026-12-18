void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float t = iTime * 0.5;
    float a = sin(t) * 0.5 + 0.5;
    float b = cos(t) * 0.5 + 0.5;

    vec3 color = vec3(0.0);
    color.r = smoothstep(0.0, 1.0, abs(uv.x) * a);
    color.g = smoothstep(0.0, 1.0, abs(uv.y) * b);
    color.b = smoothstep(0.0, 1.0, length(uv) * a * b);

    color = pow(color, vec3(1.0 / 2.2));

    fragColor = vec4(color, 1.0);
}