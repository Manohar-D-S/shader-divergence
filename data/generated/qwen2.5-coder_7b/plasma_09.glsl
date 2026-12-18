out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time in seconds
uniform vec2 iResolution; // Resolution of the output image

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the origin at the center of the screen
    uv.x *= iResolution.x / iResolution.y; // Aspect ratio correction

    // Time-based parameters
    float t = iTime * 0.5; // Adjust the speed of the effect

    // Interference pattern
    float c = 0.0;
    c += sin(uv.x * 10.0 + t) * 0.5;
    c += sin(uv.y * 10.0 + t * 0.5) * 0.5;
    c += cos(uv.x * 15.0 + t * 0.75) * 0.5;
    c += cos(uv.y * 15.0 + t * 1.0) * 0.5;

    // Color mapping
    vec3 color = vec3(c, c * 0.5, c * 0.75);
    color = abs(sin(color * 10.0)) * 2.0 - 1.0; // Distort the colors
    color = pow(color, vec3(0.5)); // Apply gamma correction

    // Saturate and output the color
    fragColor = vec4(clamp(color, 0.0, 1.0), 1.0);
}