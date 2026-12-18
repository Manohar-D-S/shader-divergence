// GLSL code for a colorful interference plasma shader

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the aspect ratio of the screen
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Time-based parameters
    float t = iTime * 0.5;

    // Color components
    vec3 color = vec3(0.0);

    // Plasma effect
    for (int i = 0; i < 3; i++) {
        float angle = float(i) * 2.0 * 3.141592653589793;
        float freq = 10.0 + sin(t + angle) * 5.0;
        float amp = 0.5 + sin(t + angle * 2.0) * 0.5;
        float dist = length(uv - vec2(cos(angle), sin(angle))) * freq;
        color += vec3(amp * sin(dist), amp * cos(dist), amp * tan(dist));
    }

    // Normalize and output the color
    fragColor = vec4(color / 3.0, 1.0);
}