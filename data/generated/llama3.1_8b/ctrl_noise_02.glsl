void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime * 0.1;
    vec2 res = iResolution.xy;

    // Clouds parameters
    float cloudSpeed = 0.1;
    float cloudSize = 0.5;
    float cloudDensity = 10.0;

    // Calculate cloud position and size
    float cloudX = sin((uv.x + time) * cloudSpeed) * cloudSize;
    float cloudY = sin((uv.y + time) * cloudSpeed) * cloudSize;

    // Calculate cloud density
    float cloudDensityValue = sin((cloudX + cloudY) * cloudDensity) * 0.5 + 0.5;

    // Calculate final color
    vec3 col = vec3(cloudDensityValue);

    // Output to screen
    fragColor = vec4(col, 1.0);
}