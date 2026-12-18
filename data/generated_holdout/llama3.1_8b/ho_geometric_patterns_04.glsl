void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float t = iTime * 0.1;

    // Rotation angle
    float angle = sin(t) * 3.14;

    // Tiling
    vec2 tileUV = floor(uv * 10.0) / 10.0;

    // Rotation matrix
    mat2 rotationMatrix = mat2(
        cos(angle), -sin(angle),
        sin(angle),  cos(angle)
    );

    // Apply rotation to tile coordinates
    vec2 rotatedTileUV = rotationMatrix * tileUV;

    // Calculate distance from center
    float dist = length(rotatedTileUV - 0.5);

    // Color based on distance and rotation
    vec3 col = vec3(
        sin(dist * 10.0 + t) * 0.5 + 0.5,
        sin(dist * 10.0 + t + 1.57) * 0.5 + 0.5,
        sin(dist * 10.0 + t + 3.14) * 0.5 + 0.5
    );

    // Output color
    fragColor = vec4(col, 1.0);
}