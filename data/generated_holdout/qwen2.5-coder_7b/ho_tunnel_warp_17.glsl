// GLSL Shader for a Warp-Speed Hyperspace Tunnel
// By Qwen, created for Shadertoy

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 1.0 + sin(time + uv.x * 10.0) * 0.5;
    uv.y += sin(time + uv.x * 5.0) * 0.1;

    uv.x *= scale;
    uv.y *= scale;

    float dist = length(uv);
    float color = 1.0 - smoothstep(0.4, 0.5, dist);

    vec3 col = vec3(0.0, 0.0, 0.0);
    col.r = sin(time + uv.x * 10.0) * 0.5 + 0.5;
    col.g = cos(time + uv.y * 10.0) * 0.5 + 0.5;
    col.b = sin(time + uv.x * 10.0 + uv.y * 10.0) * 0.5 + 0.5;

    fragColor = vec4(col * color, 1.0);
}