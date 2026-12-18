out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;  // Time in seconds
uniform vec2 iResolution;  // Resolution of the output image

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord / iResolution.xy;
    uv -= 0.5;  // Center the origin at the center of the screen

    // Time-based rotation
    float angle = iTime * 0.5;
    mat2 rot = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rot * uv;

    // Scale and offset to create the tunnel effect
    uv.y *= 2.0;
    uv.y += sin(iTime * 0.5 + uv.x * 10.0) * 0.1;

    // Distance from the center
    float dist = length(uv);

    // Color based on distance
    vec3 color = vec3(0.0);
    if (dist < 0.1) {
        color = vec3(0.0, 1.0, 0.0);  // Green for the tunnel walls
    } else if (dist < 0.2) {
        color = vec3(0.0, 0.0, 1.0);  // Blue for the tunnel floor
    } else if (dist < 0.3) {
        color = vec3(1.0, 0.0, 0.0);  // Red for the tunnel ceiling
    }

    // Brightness based on distance
    float brightness = 1.0 - smoothstep(0.2, 0.3, dist);
    color *= brightness;

    // Neon effect
    color = mix(color, vec3(0.0, 1.0, 1.0), 0.5);  // Add a cyan glow

    // Output the final color
    fragColor = vec4(color, 1.0);
}

void main() {
    mainImage(fragColor, fragCoord);
}