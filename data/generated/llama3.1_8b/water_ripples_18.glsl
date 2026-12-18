void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Water surface
    float water = sin((uv.x + t) * 10.0) * 0.5 + 0.5;

    // Rain drop
    float rain = sin((uv.y + t) * 5.0) * 0.5 + 0.5;

    // Combine water and rain
    float combined = water + rain;

    // Color
    vec3 col = vec3(combined);

    // Add some noise to the color
    col += sin((uv.x + t) * 10.0) * 0.1;

    // Output
    fragColor = vec4(col, 1.0);
}