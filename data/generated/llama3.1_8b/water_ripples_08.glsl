uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5; // shift to -0.5 to -1.5 range

    float dist = length(uv);
    float angle = atan(uv.y, uv.x);
    float ripple = sin((dist * 10.0 + iTime) * 0.1) * 0.5 + 0.5;

    vec3 col = vec3(ripple, ripple, ripple);
    fragColor = vec4(col, 1.0);
}