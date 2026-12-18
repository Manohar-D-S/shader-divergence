void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Rotate the coordinates by the current time
    float t = iTime * 0.1;
    vec2 pos = vec2(cos(t), sin(t)) * uv;

    // Map the coordinates to a polar coordinate system
    float r = length(pos);
    float theta = atan(pos.y, pos.x);

    // Create a tunnel effect by mapping the polar coordinates to a 2D grid
    float x = r * cos(theta + t);
    float y = r * sin(theta + t);

    // Map the coordinates to a 2D grid
    vec2 gridPos = vec2(x, y);

    // Create a gradient effect by mapping the grid coordinates to a color
    float grad = smoothstep(0.0, 1.0, gridPos.x) * smoothstep(0.0, 1.0, gridPos.y);
    vec3 col = vec3(grad, grad, grad);

    // Output the final color
    fragColor = vec4(col, 1.0);
}