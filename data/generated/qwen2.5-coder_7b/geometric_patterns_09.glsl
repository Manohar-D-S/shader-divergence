out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time in seconds since the start of the animation
uniform vec2 iResolution; // Resolution of the output image

// Function to calculate the distance from a point to a hexagon
float hexDistance(vec2 p, vec2 center, float size) {
    vec2 q = abs(p - center);
    vec2 r = vec2(q.x - size * sqrt(3.0) / 2.0, q.y - size * 0.5);
    return length(max(r, vec2(r.x + q.y * sqrt(3.0) / 3.0, q.y - r.x * sqrt(3.0) / 3.0)));
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    float size = 0.1; // Size of each hexagon
    float timeScale = 2.0; // Speed of the animation

    // Calculate the center of the hexagon grid
    vec2 gridCenter = vec2(0.0, 0.0);

    // Calculate the distance from the current pixel to the center of the hexagon grid
    float dist = hexDistance(uv, gridCenter, size);

    // Animate the hexagon grid
    float animation = sin(iTime * timeScale) * 0.5 + 0.5; // Sine wave for animation
    dist -= animation * size; // Adjust the distance based on the animation

    // Set the color based on the distance
    if (dist < size) {
        fragColor = vec4(1.0, 0.0, 0.0, 1.0); // Red color for hexagons
    } else {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0); // Black color for background
    }
}