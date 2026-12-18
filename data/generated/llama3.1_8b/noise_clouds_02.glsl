void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.01;

    // Clouds
    float cloud = sin((uv.x + t) * 10.0) * sin((uv.y + t) * 10.0);

    // Billowing effect
    cloud += sin((uv.x + t) * 20.0 + cloud * 10.0) * sin((uv.y + t) * 20.0 + cloud * 10.0);

    // Color
    vec3 col = vec3(cloud);

    // Output
    fragColor = vec4(col, 1.0);
}