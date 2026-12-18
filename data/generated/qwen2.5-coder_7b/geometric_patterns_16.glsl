void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Rotate the UV coordinates
    float angle = iTime * 0.5; // Adjust the rotation speed
    mat2 rot = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rot * (uv - 0.5) + 0.5;
    
    // Tile the UV coordinates
    float tileSize = 0.1; // Adjust the tile size
    uv = fract(uv / tileSize) * tileSize;
    
    // Create a geometric pattern
    float pattern = step(0.5, fract(uv.x * 10.0)) * step(0.5, fract(uv.y * 10.0));
    
    // Apply a color gradient
    vec3 color = mix(vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), pattern);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}