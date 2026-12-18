void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Calculate the polygon's center
    vec2 center = vec2(0.5, 0.5);

    // Calculate the polygon's radius
    float radius = 0.4 + sin(t) * 0.1;

    // Calculate the polygon's angle
    float angle = atan(uv.y - center.y, uv.x - center.x);

    // Calculate the distance from the center to the current pixel
    float d = length(uv - center);

    // Draw the polygon's outline
    if (d <= radius) {
        // Calculate the polygon's side
        float side = floor((angle + 3.14159) * 8.0) / 8.0;

        // Draw the polygon's side
        if (side == 0.0 || side == 1.0) {
            fragColor = vec4(1.0, 0.0, 0.0, 1.0);
        } else if (side == 2.0 || side == 3.0) {
            fragColor = vec4(0.0, 1.0, 0.0, 1.0);
        } else if (side == 4.0 || side == 5.0) {
            fragColor = vec4(0.0, 0.0, 1.0, 1.0);
        } else {
            fragColor = vec4(1.0, 1.0, 1.0, 1.0);
        }
    } else {
        // Draw the background
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}