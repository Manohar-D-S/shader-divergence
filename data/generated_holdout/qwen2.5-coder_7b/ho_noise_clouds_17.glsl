// GLSL Shader for Layered Soft Cloud Noise
// By Qwen, created for Shadertoy

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;

    vec3 color = vec3(0.0);
    float opacity = 1.0;

    for (int i = 0; i < 5; i++) {
        float layerTime = time + float(i) * 0.2;
        float layerScale = scale + float(i) * 0.5;
        vec2 layerUv = uv * layerScale + vec2(sin(layerTime), cos(layerTime)) * 0.1;
        float noise = fract(sin(dot(layerUv, vec2(12.9898, 78.233))) * 43758.5453);
        noise = smoothstep(0.0, 1.0, noise);
        noise = pow(noise, 0.5);
        color += noise * opacity;
        opacity *= 0.5;
    }

    color = clamp(color, 0.0, 1.0);
    fragColor = vec4(color, 1.0);
}