// Truchet-tile shader
// by Your Name

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale and rotate the coordinates
    uv = uv * 4.0 - 2.0;
    uv.x += sin(uv.y * 10.0 + iTime) * 0.2;
    uv.y += cos(uv.x * 10.0 + iTime) * 0.2;
    
    // Apply a rotation
    float angle = 0.25 * iTime;
    mat2 rotation = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rotation * uv;
    
    // Truchet-tile pattern
    vec2 tile = fract(uv);
    vec2 tile2 = fract(uv * 2.0);
    vec2 tile3 = fract(uv * 4.0);
    
    vec3 color = vec3(0.0);
    
    if (tile.x < 0.5) {
        if (tile.y < 0.5) {
            color = vec3(1.0, 0.0, 0.0);
        } else {
            color = vec3(0.0, 1.0, 0.0);
        }
    } else {
        if (tile.y < 0.5) {
            color = vec3(0.0, 0.0, 1.0);
        } else {
            color = vec3(1.0, 1.0, 0.0);
        }
    }
    
    // Add some variation
    color *= smoothstep(0.4, 0.6, length(tile2));
    color *= smoothstep(0.4, 0.6, length(tile3));
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}