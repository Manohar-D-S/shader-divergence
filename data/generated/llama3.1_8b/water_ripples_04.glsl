void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for ripple animation
    float time = iTime * 0.1;

    // Ripple frequency and amplitude
    float freq = 10.0;
    float amp = 0.1;

    // Calculate ripple phase
    float phase = sin((uv.x + time) * freq) * amp;

    // Calculate water level
    float waterLevel = sin((uv.y + time) * freq) * amp;

    // Combine ripple and water level to create concentric ripples
    float ripple = sin((uv.x + phase) * freq) * amp + waterLevel;

    // Output color
    fragColor = vec4(vec3(ripple), 1.0);
}