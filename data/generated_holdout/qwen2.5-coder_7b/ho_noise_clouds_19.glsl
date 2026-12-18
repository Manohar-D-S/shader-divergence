// Marbled, Domain-Warped Cloud Noise Shader
// By Qwen, inspired by Shadertoy community
// https://www.shadertoy.com/view/MdX3z8

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0 + sin(time) * 2.0;
    float noiseScale = 0.1 + cos(time) * 0.05;

    vec2 p = uv * scale;
    vec2 q = p + vec2(cos(time), sin(time)) * 0.5;
    vec2 r = p + vec2(sin(time), cos(time)) * 0.5;

    float n1 = fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
    float n2 = fract(sin(dot(q, vec2(12.9898, 78.233))) * 43758.5453);
    float n3 = fract(sin(dot(r, vec2(12.9898, 78.233))) * 43758.5453);

    float noise = (n1 + n2 + n3) / 3.0;

    noise = smoothstep(0.0, 1.0, noise);
    noise = pow(noise, 2.0);

    vec3 color = vec3(noise);
    color = mix(vec3(0.8, 0.8, 1.0), vec3(1.0, 1.0, 1.0), noise);

    fragColor = vec4(color, 1.0);
}