// GLSL Shader for Raindrops on Water
// By Qwen, inspired by Shadertoy
// https://www.shadertoy.com/view/3t3Gz8

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip Y-axis for screen space

    // Time-based parameters
    float time = iTime * 0.5;
    float speed = 0.5 + sin(time) * 0.5;
    float dropSize = 0.02 + sin(time * 2.0) * 0.01;

    // Water surface
    float waterLevel = 0.5;
    float waterHeight = sin(uv.x * 10.0 + time * 2.0) * 0.05 + waterLevel;

    // Raindrop effect
    float dropFall = sin(uv.y * 100.0 + time * speed) * dropSize;
    float dropOpacity = smoothstep(waterLevel - dropFall, waterLevel, uv.y);

    // Color and lighting
    vec3 waterColor = vec3(0.0, 0.3, 0.5);
    vec3 dropColor = vec3(0.0, 0.0, 1.0);
    vec3 finalColor = mix(waterColor, dropColor, dropOpacity);

    // Fog effect
    float fog = smoothstep(0.9, 1.0, uv.y);
    finalColor = mix(finalColor, vec3(0.0, 0.0, 0.0), fog);

    fragColor = vec4(finalColor, 1.0);
}