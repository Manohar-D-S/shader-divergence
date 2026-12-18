void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Scale and center the UV coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Time varying factor
    float t = iTime * 0.5;

    // Concentric polygon pattern
    float angle = atan(uv.y, uv.x);
    float radius = length(uv);
    float polygonCount = 12.0;
    float polygonAngle = angle * polygonCount;
    float polygonRadius = radius * polygonCount;

    // Animation effect
    float animation = sin(polygonAngle + t) * 0.5 + 0.5;

    // Color based on animation
    col = vec3(animation, 1.0 - animation, 0.5);

    // Output color
    fragColor = vec4(col, 1.0);
}