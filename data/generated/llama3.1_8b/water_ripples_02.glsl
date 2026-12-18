void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Calculate the drop's position and velocity
    float dropX = sin(t + uv.x * 10.0) * 0.5 + 0.5;
    float dropY = sin(t + uv.y * 10.0) * 0.5 + 0.5;

    // Calculate the drop's size and color
    float size = 0.05 + sin(t + uv.x * 10.0) * 0.01;
    vec3 color = vec3(0.1, 0.2, 0.5);

    // Draw the drop
    if (length(uv - vec2(dropX, dropY)) < size) {
        fragColor = vec4(color, 1.0);
    } else {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}