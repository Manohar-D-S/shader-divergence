void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and center the coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based animation
    float t = iTime * 0.5;

    // Concentric polygon pattern
    float angle = atan(uv.y, uv.x);
    float radius = length(uv);
    float polygonCount = 10.0;
    float polygonAngle = angle * polygonCount;
    float polygonRadius = sin(polygonAngle) * 0.5 + 0.5;

    // Animation effect
    float animation = sin(polygonRadius * 10.0 + t) * 0.5 + 0.5;

    // Color based on the polygon pattern
    vec3 color = vec3(animation, 0.5, 1.0 - animation);

    // Output the final color
    fragColor = vec4(color, 1.0);
}