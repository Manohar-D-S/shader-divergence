// Main image shader for cellular noise with glowing edges

uniform vec2 iResolution; // resolution of the current screen
uniform float iTime; // time in seconds

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Cellular noise function
    float noise = 0.0;
    for (int i = -3; i <= 3; i++) {
        for (int j = -3; j <= 3; j++) {
            vec2 p = vec2(float(i), float(j)) + uv;
            float d = length(p);
            noise += sin((p.x + iTime) * 10.0) * sin((p.y + iTime) * 10.0) * sin(d * 10.0);
        }
    }
    noise = (noise + 1.0) / 8.0; // normalize noise to 0-1 range

    // Glowing edges effect
    float edge = 0.0;
    vec2 p = uv;
    float d = length(p);
    edge = sin(d * 10.0) * 0.5 + 0.5; // create a smooth edge

    // Combine noise and edge
    vec3 col = vec3(noise, noise, noise) * edge + vec3(0.0, 0.0, 0.0) * (1.0 - edge);

    // Output the final color
    fragColor = vec4(col, 1.0);
}