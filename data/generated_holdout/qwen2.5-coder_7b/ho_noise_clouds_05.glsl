void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float layers = 10.0;

    vec3 color = vec3(0.0);

    for (float i = 0.0; i < layers; i++)
    {
        float layerScale = scale * (i + 1.0);
        float layerTime = time * (i + 1.0);
        vec2 layerUv = uv * layerScale + vec2(layerTime * 0.1, layerTime * 0.2);
        vec2 layerNoise = fract(sin(vec2(dot(layerUv, vec2(123.45, 67.89)), dot(layerUv, vec2(98.76, 54.32)))) * 43758.5453);
        layerNoise = layerNoise * 2.0 - 1.0;
        layerNoise = smoothstep(-0.1, 0.1, layerNoise);
        layerNoise *= layerScale * 0.01;
        color += layerNoise;
    }

    color = smoothstep(0.0, 1.0, color);
    color = pow(color, vec3(1.0 / 2.2));

    fragColor = vec4(color, 1.0);
}