void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Cloud density and movement
    float cloudDensity = sin((uv.x + t) * 10.0) * 0.5 + 0.5;
    float cloudSpeed = sin((uv.y + t) * 5.0) * 0.1 + 0.1;

    // Cloud shape and size
    float cloudSize = pow(cloudDensity, 2.0) * 0.5 + 0.5;
    float cloudShape = sin((uv.x + t) * 20.0) * 0.5 + 0.5;

    // Cloud color
    vec3 cloudColor = vec3(0.8, 0.8, 0.8);

    // Combine cloud density, speed, size, and shape to create a billowing effect
    float billow = (cloudDensity + cloudSpeed * cloudSize * cloudShape) * 0.5 + 0.5;

    // Output color
    vec3 col = vec3(billow);
    col = mix(col, cloudColor, cloudDensity);

    // Output final color
    fragColor = vec4(col, 1.0);
}