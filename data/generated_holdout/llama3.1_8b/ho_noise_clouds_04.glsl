void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Cloud parameters
    float cloudScale = 0.1;
    float cloudSpeed = 0.05;

    // FBM parameters
    float lacunarity = 2.0;
    float gain = 0.5;

    // Calculate FBM
    float fbm = 0.0;
    for (int i = 0; i < 6; i++) {
        fbm += abs(sin((uv + vec2(time * cloudSpeed, 0.0)) * cloudScale * float(i)));
        cloudScale *= lacunarity;
        fbm *= gain;
    }

    // Map FBM to color
    vec3 col = vec3(fbm);

    // Add some noise to the color
    col += sin((uv + vec2(time * cloudSpeed, 0.0)) * 10.0);

    // Output to screen
    fragColor = vec4(col, 1.0);
}