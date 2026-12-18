void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    float dist = length(uv - center);
    float speed = 0.1;
    float ripple = sin((dist * 10.0 + iTime * speed) * 0.1);
    vec3 col = vec3(ripple);
    fragColor = vec4(col, 1.0);
}