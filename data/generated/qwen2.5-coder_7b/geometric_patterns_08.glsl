out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time in seconds
uniform vec2 iResolution; // Resolution of the output image

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates to [-1, 1]
    vec2 uv = fragCoord / iResolution * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Rotate the UV coordinates
    float angle = iTime * 0.5; // Adjust the rotation speed
    mat2 rot = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rot * uv;

    // Tile the UV coordinates
    float tileSize = 0.2; // Adjust the tile size
    uv = fract(uv / tileSize) * tileSize;

    // Create geometric shapes
    float shape = 0.0;
    float dist = length(uv);
    shape = smoothstep(0.1, 0.15, dist);

    // Add more shapes if desired
    // For example, a square:
    // shape = max(shape, smoothstep(0.1, 0.15, abs(uv.x) + abs(uv.y)));

    // Color the shape
    vec3 color = vec3(0.0);
    if (shape > 0.0) {
        color = vec3(1.0, 0.0, 0.0); // Red color for the shape
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}