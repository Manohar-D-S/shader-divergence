void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Input variables
    vec2 uv = fragCoord.xy / iResolution.xy;
    float time = iTime;

    // Chromatic aberration parameters
    vec3 colorShift = vec3(0.001, 0.001, 0.001); // Adjust these values to control the intensity of chromatic aberration
    vec2 chromaticOffset = vec2(0.001, 0.001); // Adjust these values to control the offset of chromatic aberration

    // Film grain parameters
    float grainIntensity = 0.01; // Adjust this value to control the intensity of film grain
    float grainSize = 0.01; // Adjust this value to control the size of film grain

    // Calculate chromatic aberration
    vec3 color = vec3(0.0);
    color.r = texture2D(iChannel0, uv + chromaticOffset * vec2(1.0, 0.0)).r;
    color.g = texture2D(iChannel0, uv + chromaticOffset * vec2(0.0, 1.0)).g;
    color.b = texture2D(iChannel0, uv + chromaticOffset * vec2(-1.0, 0.0)).b;

    // Add film grain
    vec2 grain = fract(uv * iResolution.xy / grainSize + time);
    grain = (fract(grain * 100.0) - 0.5) * grainIntensity;

    // Combine chromatic aberration and film grain
    fragColor = vec4(color + grain, 1.0);
}