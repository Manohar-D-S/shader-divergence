void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Input parameters
    vec2 uv = fragCoord.xy / iResolution.xy;
    float time = iTime;

    // Scene parameters
    vec3 color = vec3(0.0);
    vec3 grain = vec3(0.0);
    vec3 aberration = vec3(0.0);

    // Film grain
    grain = vec3(rand(uv + time), rand(uv + time + 1.0), rand(uv + time + 2.0)) * 0.01;

    // Chromatic aberration
    vec2 uvR = uv + vec2(0.001, 0.0);
    vec2 uvG = uv;
    vec2 uvB = uv - vec2(0.001, 0.0);
    vec3 colorR = texture2D(iChannel0, uvR).rgb;
    vec3 colorG = texture2D(iChannel0, uvG).rgb;
    vec3 colorB = texture2D(iChannel0, uvB).rgb;
    aberration = (colorR + colorG + colorB) / 3.0;

    // Combine color, grain, and aberration
    color = aberration + grain;

    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Helper function to generate pseudo-random numbers
float rand(vec2 co) {
    return fract(sin(dot(co.xy, vec2(12.9898, 78.233))) * 43758.5453);
}