void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Cellular noise function
    float noise = 0.0;
    for (int i = -4; i <= 4; i++) {
        for (int j = -4; j <= 4; j++) {
            float d = length(vec2(i, j)) * 0.1;
            noise += sin((uv + vec2(i, j) + vec2(d * sin(t), d * cos(t))) * 12.0) * 0.1;
        }
    }

    // Edge detection
    float edge = 0.0;
    for (int i = -1; i <= 1; i++) {
        for (int j = -1; j <= 1; j++) {
            float d = length(vec2(i, j)) * 0.1;
            edge += abs(sin((uv + vec2(i, j) + vec2(d * sin(t), d * cos(t))) * 12.0)) * 0.1;
        }
    }

    // Combine noise and edge
    float col = noise + edge * 0.5;

    // Output color
    fragColor = vec4(vec3(col), 1.0);
}