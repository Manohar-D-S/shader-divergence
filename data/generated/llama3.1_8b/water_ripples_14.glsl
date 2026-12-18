void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Calculate the drop position and size
    float dropX = sin(t * 0.1 + uv.x * 10.0) * 0.2;
    float dropY = sin(t * 0.1 + uv.y * 10.0) * 0.2;

    // Calculate the drop's radius and depth
    float radius = 0.05 + sin(t * 0.2 + uv.x * 10.0) * 0.01;
    float depth = 0.1 + sin(t * 0.3 + uv.y * 10.0) * 0.01;

    // Calculate the drop's color
    vec3 col = vec3(0.0);
    if (length((uv - vec2(dropX, dropY)) / radius) < 1.0) {
        col = vec3(0.5, 0.5, 0.5);
    }

    // Calculate the water's color
    vec3 waterCol = vec3(0.0);
    waterCol += vec3(0.1, 0.2, 0.3) * (1.0 - col);
    waterCol += vec3(0.4, 0.5, 0.6) * col;

    // Add some noise to the water's color
    waterCol += vec3(sin(t * 0.1 + uv.x * 10.0), sin(t * 0.1 + uv.y * 10.0), 0.0) * 0.1;

    // Output the final color
    fragColor = vec4(waterCol, 1.0);
}