void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Wave frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Calculate wave height
    float wave = sin((uv.x + t) * freq) * amp;

    // Add some noise to create a more organic look
    float noise = sin((uv.y + t) * 10.0) * 0.1;

    // Combine wave and noise to create the final height
    float height = wave + noise;

    // Map height to color
    vec3 col = vec3(height);

    // Output to screen
    fragColor = vec4(col,1.0);
}