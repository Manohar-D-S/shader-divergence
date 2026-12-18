// Shadertoy: Throbbing Wormhole Tunnel
// by Qwen (Alibaba Cloud)
// https://www.shadertoy.com/view/3t3Sz2

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;
    
    float time = iTime * 0.5;
    float scale = 1.0 + sin(time) * 0.2;
    uv *= scale;
    
    float angle = atan(uv.y, uv.x);
    float radius = length(uv);
    
    float distort = sin(angle * 10.0 + time) * 0.1;
    uv.x += cos(angle + time) * distort * radius;
    uv.y += sin(angle + time) * distort * radius;
    
    uv = uv * 0.5 + 0.5;
    uv.x *= iResolution.y / iResolution.x;
    
    vec3 col = vec3(0.0);
    col.r = sin(uv.x * 10.0 + time) * 0.5 + 0.5;
    col.g = cos(uv.y * 10.0 + time) * 0.5 + 0.5;
    col.b = sin(uv.x * 10.0 + uv.y * 10.0 + time) * 0.5 + 0.5;
    
    fragColor = vec4(col, 1.0);
}