// Shadertoy-compatible GLSL shader
// Animated color-graded pattern with soft bloom glow

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Input parameters
    vec2 uv = fragCoord.xy / iResolution.xy;
    float time = iTime;

    // Color grading parameters
    vec3 color = vec3(0.0);
    float intensity = 1.0;

    // Animated pattern
    float pattern = sin(uv.x * 10.0 + time) * cos(uv.y * 10.0 + time) * 0.5 + 0.5;
    color += pattern * vec3(0.5, 0.0, 0.5);

    // Soft bloom glow
    vec2 offset = vec2(0.01, 0.01);
    vec3 bloom = texture(iChannel0, uv + offset).rgb + texture(iChannel0, uv - offset).rgb;
    bloom += texture(iChannel0, uv + offset * 2.0).rgb + texture(iChannel0, uv - offset * 2.0).rgb;
    bloom /= 4.0;
    bloom *= intensity;

    // Final color
    fragColor = vec4(color + bloom, 1.0);
}