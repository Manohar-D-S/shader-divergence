void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and rotate the UV coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;
    uv = rotate(uv, iTime * 0.5);

    // Truchet tile pattern
    vec2 tile = fract(uv * 4.0);
    vec2 tile2 = fract(uv * 4.0 + vec2(0.5, 0.5));
    vec2 tile3 = fract(uv * 4.0 + vec2(0.25, 0.75));
    vec2 tile4 = fract(uv * 4.0 + vec2(0.75, 0.25));

    vec3 color = vec3(0.0);

    if (tile.x < 0.5 && tile.y < 0.5) {
        color = vec3(1.0, 0.0, 0.0);
    } else if (tile.x >= 0.5 && tile.y < 0.5) {
        color = vec3(0.0, 1.0, 0.0);
    } else if (tile.x < 0.5 && tile.y >= 0.5) {
        color = vec3(0.0, 0.0, 1.0);
    } else {
        color = vec3(1.0, 1.0, 1.0);
    }

    if (tile2.x < 0.5 && tile2.y < 0.5) {
        color = vec3(1.0, 0.0, 0.0);
    } else if (tile2.x >= 0.5 && tile2.y < 0.5) {
        color = vec3(0.0, 1.0, 0.0);
    } else if (tile2.x < 0.5 && tile2.y >= 0.5) {
        color = vec3(0.0, 0.0, 1.0);
    } else {
        color = vec3(1.0, 1.0, 1.0);
    }

    if (tile3.x < 0.5 && tile3.y < 0.5) {
        color = vec3(1.0, 0.0, 0.0);
    } else if (tile3.x >= 0.5 && tile3.y < 0.5) {
        color = vec3(0.0, 1.0, 0.0);
    } else if (tile3.x < 0.5 && tile3.y >= 0.5) {
        color = vec3(0.0, 0.0, 1.0);
    } else {
        color = vec3(1.0, 1.0, 1.0);
    }

    if (tile4.x < 0.5 && tile4.y < 0.5) {
        color = vec3(1.0, 0.0, 0.0);
    } else if (tile4.x >= 0.5 && tile4.y < 0.5) {
        color = vec3(0.0, 1.0, 0.0);
    } else if (tile4.x < 0.5 && tile4.y >= 0.5) {
        color = vec3(0.0, 0.0, 1.0);
    } else {
        color = vec3(1.0, 1.0, 1.0);
    }

    // Output to screen
    fragColor = vec4(color, 1.0);
}

// Helper function to rotate 2D vector
vec2 rotate(vec2 v, float angle) {
    float s = sin(angle);
    float c = cos(angle);
    return mat2(c, -s, s, c) * v;
}