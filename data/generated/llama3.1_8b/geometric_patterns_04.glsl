void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float time = iTime * 0.1;

    // Rotation angle
    float angle = time;

    // Tiling parameters
    float tileScale = 5.0;
    float tileOffset = 0.5;

    // Calculate tile coordinates
    vec2 tileUV = floor(uv * tileScale) + vec2(tileOffset, tileOffset);

    // Rotate tile coordinates
    tileUV = rotate(tileUV, angle);

    // Calculate fragment color
    vec3 col = vec3(0.0);
    for (int i = 0; i < 5; i++) {
        for (int j = 0; j < 5; j++) {
            vec2 tileUV2 = tileUV + vec2(i, j);
            col += sin(tileUV2.x * 10.0 + iTime) * sin(tileUV2.y * 10.0 + iTime);
        }
    }
    col /= 25.0;

    // Output fragment color
    fragColor = vec4(col, 1.0);
}

// Rotate a 2D vector by a given angle
vec2 rotate(vec2 v, float a) {
    float c = cos(a);
    float s = sin(a);
    return vec2(c * v.x - s * v.y, s * v.x + c * v.y);
}