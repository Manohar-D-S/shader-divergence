void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Scale and offset
    float scale = 10.0;
    float offset = 0.5;

    // Wave parameters
    float waveSpeed = 1.0;
    float waveAmplitude = 0.5;

    // Calculate wave position
    float wavePos = sin((uv.x + t * waveSpeed) * scale) * waveAmplitude + offset;

    // Calculate wave gradient
    float waveGrad = (uv.x + t * waveSpeed) * scale * cos((uv.x + t * waveSpeed) * scale);

    // Calculate wave color
    vec3 col = vec3(wavePos, wavePos, wavePos);

    // Add some noise to the wave
    float noise = sin((uv.y + t * 2.0) * 10.0);
    col += vec3(noise, noise, noise) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}