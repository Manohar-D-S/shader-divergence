void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 0.5 + 0.2 * sin(time);
    float angle = time * 0.1;
    mat2 rot = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));

    uv = rot * uv;
    uv *= scale;

    float dist = length(uv);
    float color = 1.0 - smoothstep(0.0, 0.1, dist);

    fragColor = vec4(vec3(color), 1.0);
}