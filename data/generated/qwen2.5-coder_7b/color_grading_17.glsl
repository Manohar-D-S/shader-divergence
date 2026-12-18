// iChannel0: none, iChannel1: none, iChannel2: none, iChannel3: none
// iFrame: int, iChannelResolution: vec3[]
// iDate: vec4 (year, month, day, time in seconds), iSampleRate: float

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;

    // Chromatic aberration
    vec3 color = vec3(0.0);
    color.r = texture(iChannel0, uv + vec2(0.01, 0.0) * iTime).r;
    color.g = texture(iChannel0, uv).g;
    color.b = texture(iChannel0, uv - vec2(0.01, 0.0) * iTime).b;

    // Film grain
    float grain = fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453);
    grain = mix(0.0, grain, 0.1); // Adjust the intensity of the grain

    // Combine color and grain
    fragColor = vec4(color + grain, 1.0);
}