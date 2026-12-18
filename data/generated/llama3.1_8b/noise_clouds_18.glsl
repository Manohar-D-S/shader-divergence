void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float time = iTime * 0.1;

    // Clouds parameters
    float cloudSpeed = 0.1;
    float cloudSize = 0.5;
    float cloudDensity = 10.0;

    // Calculate cloud position
    vec2 cloudPos = vec2(sin(time + uv.x * cloudSpeed), cos(time + uv.y * cloudSpeed));

    // Calculate cloud height
    float cloudHeight = sin(cloudPos.x * cloudDensity + time) * 0.5 + 0.5;

    // Calculate cloud color
    vec3 cloudColor = vec3(0.5, 0.5, 0.5);

    // Calculate final color
    vec3 finalColor = mix(vec3(0.0), cloudColor, cloudHeight);

    // Output the final color
    fragColor = vec4(finalColor, 1.0);
}