void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime;
    vec2 res = iResolution.xy;

    // Plasma parameters
    float freq = 10.0;
    float amp = 0.5;
    float speed = 0.1;

    // Calculate plasma frequency and amplitude
    float plasmaFreq = freq * (1.0 + sin(time * speed));
    float plasmaAmp = amp * (1.0 + sin(time * speed));

    // Calculate plasma color
    vec3 plasmaColor = vec3(
        sin(plasmaFreq * uv.x + time * speed) * plasmaAmp,
        sin(plasmaFreq * uv.y + time * speed) * plasmaAmp,
        sin(plasmaFreq * (uv.x + uv.y) + time * speed) * plasmaAmp
    );

    // Add some noise to the plasma color
    plasmaColor += 0.1 * sin(plasmaFreq * (uv.x + uv.y) + time * speed);

    // Output the plasma color
    fragColor = vec4(plasmaColor, 1.0);
}