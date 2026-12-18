void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent offset for rolling clouds
    float t = iTime * 0.1;
    uv.x += sin(t + uv.y * 10.0) * 0.1;

    // Cloud density and size parameters
    float cloudDensity = 0.5;
    float cloudSize = 0.5;

    // Calculate cloud height
    float cloudHeight = 0.0;
    for (int i = 0; i < 10; i++) {
        float freq = pow(2.0, float(i));
        float amp = pow(cloudDensity, float(i));
        cloudHeight += amp * sin((uv.x * freq + t) * 10.0) * 0.1;
    }

    // Cloud color
    vec3 cloudColor = vec3(0.5, 0.7, 1.0);

    // Final color
    vec3 col = vec3(0.0);
    if (cloudHeight > 0.0) {
        col = cloudColor * cloudHeight;
    }

    // Output final color
    fragColor = vec4(col, 1.0);
}