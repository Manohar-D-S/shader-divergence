void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float noise = 0.0;
    float layers = 10.0;
    float layerScale = 1.0;

    for (float i = 0.0; i < layers; i++)
    {
        float layerTime = time + i * 0.1;
        float layerScale = 1.0 + i * 0.1;
        float layerNoise = fract(sin(dot(uv * layerScale, vec2(12.9898, 78.233))) * 43758.5453);
        noise += layerNoise * layerScale;
    }

    noise = abs(noise) * 0.5;
    noise = smoothstep(0.0, 1.0, noise);

    fragColor = vec4(vec3(noise), 1.0);
}