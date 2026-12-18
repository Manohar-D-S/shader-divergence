// Shadertoy
// Truchet Tile Pattern

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Truchet tile pattern
    vec2 tileUV = floor(uv * 2.0);
    vec2 tileUV2 = floor((uv + 0.5) * 2.0);

    // Color calculation
    vec3 col = vec3(0.0);
    if (tileUV.x % 2.0 == 0.0 && tileUV.y % 2.0 == 0.0) {
        col = vec3(1.0, 0.0, 0.0);
    } else if (tileUV.x % 2.0 == 0.0 && tileUV.y % 2.0 == 1.0) {
        col = vec3(0.0, 1.0, 0.0);
    } else if (tileUV.x % 2.0 == 1.0 && tileUV.y % 2.0 == 0.0) {
        col = vec3(0.0, 0.0, 1.0);
    } else {
        col = vec3(1.0, 1.0, 1.0);
    }

    // Animation
    col = mix(col, vec3(0.0), sin(iTime * 10.0));

    // Output
    fragColor = vec4(col, 1.0);
}