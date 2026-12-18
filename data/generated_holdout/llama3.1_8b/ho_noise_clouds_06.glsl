void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent offset for rolling clouds
    float t = iTime * 0.1;
    uv.x += sin(t + uv.y * 10.0) * 0.1;

    // Cloud density function
    float cloudDensity = 0.0;
    for (int i = 0; i < 10; i++) {
        float freq = float(i) * 0.1;
        cloudDensity += sin((uv.x + freq) * 10.0 + t) * 0.1;
    }

    // Cloud color
    vec3 cloudColor = vec3(0.8, 0.9, 1.0) * cloudDensity;

    // Background color
    vec3 backgroundColor = vec3(0.2, 0.4, 0.6);

    // Combine cloud and background colors
    fragColor = vec4(mix(backgroundColor, cloudColor, cloudDensity), 1.0);
}