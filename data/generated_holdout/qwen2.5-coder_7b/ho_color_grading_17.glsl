// Shadertoy GLSL shader with film grain and chromatic aberration
// by Qwen

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec2 grain = fract(uv * 100.0 + iTime * 10.0);
    vec3 color = vec3(0.0);

    // Film grain
    color += grain * 0.05;

    // Chromatic aberration
    vec2 offsetR = vec2(0.005, 0.0);
    vec2 offsetG = vec2(0.0, 0.005);
    vec2 offsetB = vec2(-0.005, -0.005);
    vec3 colorR = texture(iChannel0, uv + offsetR).rgb;
    vec3 colorG = texture(iChannel0, uv + offsetG).rgb;
    vec3 colorB = texture(iChannel0, uv + offsetB).rgb;
    color = mix(colorR, colorG, 0.5);
    color = mix(color, colorB, 0.5);

    fragColor = vec4(color, 1.0);
}