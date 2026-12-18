void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float t = iTime * 0.1;
    vec2 res = iResolution.xy;

    // Cloud noise parameters
    float freq = 10.0;
    float amp = 0.5;
    float octaves = 6.0;

    // Domain warping parameters
    float warpFreq = 2.0;
    float warpAmp = 0.1;

    // Marble parameters
    float marbleFreq = 5.0;
    float marbleAmp = 0.2;

    // Calculate cloud noise
    float cloud = 0.0;
    for (int i = 0; i < int(octaves); i++) {
        cloud += (sin((uv + t * warpFreq) * freq + i * 3.14) * amp);
        freq *= 2.0;
        amp *= 0.5;
    }

    // Domain warp
    vec2 warpUv = (uv + sin(t * warpFreq) * warpAmp) * res;

    // Marble
    float marble = 0.0;
    for (int i = 0; i < int(octaves); i++) {
        marble += (sin((warpUv + t * marbleFreq) * marbleFreq + i * 3.14) * marbleAmp);
        marbleFreq *= 2.0;
        marbleAmp *= 0.5;
    }

    // Combine cloud noise and marble
    cloud += marble;

    // Output color
    fragColor = vec4(clamp(cloud, 0.0, 1.0), 1.0);
}