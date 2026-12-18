void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    // Film Grain
    float grain = fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453);
    grain = mix(0.0, grain, 0.05);

    // Chromatic Aberration
    vec3 rgb = vec3(0.0);
    rgb.r = texture2D(iChannel0, uv + vec2(0.001, 0.0)).r;
    rgb.g = texture2D(iChannel0, uv).g;
    rgb.b = texture2D(iChannel0, uv - vec2(0.001, 0.0)).b;

    // Combine Grain and Color
    fragColor = vec4(rgb + grain, 1.0);
}