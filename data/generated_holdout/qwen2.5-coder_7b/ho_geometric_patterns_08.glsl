void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Get the aspect ratio of the screen
    float aspect = iResolution.x / iResolution.y;

    // Normalize the coordinates to [-1, 1]
    vec2 uv = fragCoord / iResolution.xy * 2.0 - 1.0;
    uv.x *= aspect; // Adjust for aspect ratio

    // Time-based rotation
    float angle = iTime * 0.5;

    // Rotate the UV coordinates
    mat2 rotationMatrix = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rotationMatrix * uv;

    // Tile the UV coordinates
    uv = fract(uv * 10.0); // Adjust the tiling factor as needed

    // Create a geometric motif
    float squareSize = 0.2; // Adjust the size of the squares
    vec2 square = step(squareSize, abs(uv - 0.5)) * step(1.0 - squareSize, abs(uv - 0.5));

    // Combine the squares
    vec3 color = vec3(0.0);
    color += square.r * vec3(1.0, 0.0, 0.0); // Red square
    color += square.g * vec3(0.0, 1.0, 0.0); // Green square
    color += square.b * vec3(0.0, 0.0, 1.0); // Blue square

    // Output the final color
    fragColor = vec4(color, 1.0);
}