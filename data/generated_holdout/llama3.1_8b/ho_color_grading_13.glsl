void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for film grain
    float grainOffset = sin(iTime * 0.1) * 0.1;

    // Chromatic aberration parameters
    float caAmount = 0.05;
    float caSpeed = 0.5;

    // Calculate chromatic aberration offset
    vec2 caOffset = vec2(
        sin((uv.x + grainOffset) * caSpeed) * caAmount,
        sin((uv.y + grainOffset) * caSpeed) * caAmount
    );

    // Apply chromatic aberration
    vec3 caColor = vec3(
        texture2D(iChannel0, uv + caOffset).r,
        texture2D(iChannel0, uv).g,
        texture2D(iChannel0, uv - caOffset).b
    );

    // Add film grain noise
    caColor += texture2D(iChannel0, uv + grainOffset).rgb * 0.05;

    // Output final color
    fragColor = vec4(caColor, 1.0);
}