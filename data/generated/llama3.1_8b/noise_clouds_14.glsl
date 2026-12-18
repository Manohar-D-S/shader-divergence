void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime;
    vec2 res = iResolution.xy;

    // Cloud density and speed
    float density = 0.5 + sin((uv.x + time * 0.1) * 10.0) * 0.2;
    float speed = 0.05 + sin(time * 0.5) * 0.05;

    // Cloud movement
    uv += vec2(sin(time * speed), cos(time * speed)) * density;

    // Cloud shape and size
    float cloud = smoothstep(0.2, 0.8, density);
    cloud *= smoothstep(0.2, 0.8, sin((uv.x + time * 0.1) * 10.0));

    // Color and lighting
    vec3 col = vec3(cloud);
    col *= 0.5 + 0.5 * sin((uv.y + time * 0.1) * 10.0);
    col *= 0.5 + 0.5 * sin((uv.x + time * 0.1) * 10.0);

    // Output
    fragColor = vec4(col, 1.0);
}