void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec2 pixelSize = 1.0 / iResolution.xy;

    // Chromatic aberration
    vec3 color = vec3(0.0);
    color.r = texture(iChannel0, uv + pixelSize * vec2(0.005, 0.0)).r;
    color.g = texture(iChannel0, uv + pixelSize * vec2(0.002, 0.0)).g;
    color.b = texture(iChannel0, uv).b;

    // Film grain
    float grain = fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453);
    color += grain * vec3(0.05);

    // Animation
    uv += sin(uv * iTime * 10.0) * 0.01;

    fragColor = vec4(color, 1.0);
}