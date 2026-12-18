void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime;
    vec2 res = iResolution.xy;

    // Cloud parameters
    float cloudSpeed = 0.01;
    float cloudSize = 0.1;
    float cloudDensity = 10.0;

    // Calculate cloud position and size
    vec2 cloudPos = vec2(sin(time * cloudSpeed + uv.x * 10.0), cos(time * cloudSpeed + uv.y * 10.0));
    float cloudSizeX = cloudSize * (1.0 + sin(time * 0.1 + uv.x * 10.0));
    float cloudSizeY = cloudSize * (1.0 + cos(time * 0.1 + uv.y * 10.0));

    // Calculate cloud noise
    float noise = 0.0;
    for (int i = 0; i < 10; i++) {
        noise += sin((cloudPos.x + float(i) * 0.1) * 10.0 + time * 0.1) * 0.1;
        noise += sin((cloudPos.y + float(i) * 0.1) * 10.0 + time * 0.1) * 0.1;
    }
    noise = (noise * 0.1 + 0.5) * cloudDensity;

    // Calculate final color
    vec3 col = vec3(0.0);
    if (noise > 0.0) {
        col = vec3(1.0, 1.0, 1.0) * (1.0 - noise);
    }

    // Output color
    fragColor = vec4(col, 1.0);
}