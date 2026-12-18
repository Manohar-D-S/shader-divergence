// Shadertoy GLSL shader for a neon-lit tunnel flight animation
// by Qwen (Alibaba Cloud)

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float tunnelLength = 10.0;
    float tunnelWidth = 1.0;
    float tunnelSpeed = 0.5;

    // Calculate tunnel position
    float tunnelPos = mod(time * tunnelSpeed, tunnelLength);
    float tunnelDist = length(uv.x) - tunnelWidth * 0.5;

    // Calculate tunnel lighting
    float tunnelLight = smoothstep(tunnelWidth * 0.5, tunnelWidth * 0.5 - 0.1, tunnelDist);
    tunnelLight *= smoothstep(tunnelLength - 1.0, tunnelLength - 1.1, tunnelPos - uv.y);

    // Calculate neon color
    vec3 neonColor = vec3(0.0, 0.5, 1.0);
    neonColor *= tunnelLight * 2.0;
    neonColor = clamp(neonColor, 0.0, 1.0);

    // Calculate background color
    vec3 bgColor = vec3(0.0, 0.0, 0.0);
    bgColor = mix(bgColor, neonColor, tunnelLight);

    // Apply glow effect
    float glow = smoothstep(0.0, 0.1, tunnelLight);
    bgColor += neonColor * glow * 0.5;

    // Output final color
    fragColor = vec4(bgColor, 1.0);
}