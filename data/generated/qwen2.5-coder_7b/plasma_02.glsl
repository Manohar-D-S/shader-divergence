void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Swirl effect parameters
    float swirlRadius = 0.5;
    float swirlSpeed = 1.0;

    // Distance from the center
    float dist = length(uv - vec2(0.5));

    // Swirl effect
    float swirl = sin(dist * swirlRadius * iTime * swirlSpeed) * 0.5 + 0.5;

    // Rainbow colors
    float r = sin(uv.x * 100.0 + iTime * 0.5) * 0.5 + 0.5;
    float g = sin(uv.y * 100.0 + iTime * 0.5) * 0.5 + 0.5;
    float b = sin(uv.x * 100.0 + uv.y * 100.0 + iTime * 0.5) * 0.5 + 0.5;

    // Combine colors with swirl effect
    col = vec3(r, g, b) * swirl;

    // Output color
    fragColor = vec4(col, 1.0);
}