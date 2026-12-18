void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float t = iTime * 0.5;

    // Warp effect parameters
    float scale = 10.0;
    float speed = 0.5;

    // Distortion based on polar coordinates
    vec2 p = uv * scale - vec2(0.5);
    float r = length(p);
    float theta = atan(p.y, p.x);
    theta += sin(r * speed + t) * 0.1;
    p.x = r * cos(theta);
    p.y = r * sin(theta);

    // Final coordinates
    uv = p / scale + vec2(0.5);

    // Color based on the distorted coordinates
    vec3 col = vec3(0.0);
    col.r = sin(uv.x * 100.0 + t) * 0.5 + 0.5;
    col.g = sin(uv.y * 100.0 + t) * 0.5 + 0.5;
    col.b = sin((uv.x + uv.y) * 100.0 + t) * 0.5 + 0.5;

    // Output the final color
    fragColor = vec4(col, 1.0);
}