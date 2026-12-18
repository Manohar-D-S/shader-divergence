void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent offset for animation
    float t = iTime * 0.1;

    // Calculate hexagon coordinates
    float x = floor(uv.x * 6.0) + t;
    float y = floor(uv.y * 6.0) + t;

    // Calculate distance from center of hexagon
    float d = distance(vec2(x, y), vec2(3.0, 3.0));

    // Color based on distance and time
    float c = sin(d * 0.1 + t) * 0.5 + 0.5;

    // Output color
    fragColor = vec4(c, c, c, 1.0);
}