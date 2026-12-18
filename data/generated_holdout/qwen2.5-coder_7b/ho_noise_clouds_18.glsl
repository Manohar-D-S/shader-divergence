// GLSL Shader for Rolling Procedural Clouds
// By Qwen, created for Shadertoy

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip Y-axis for top-left origin

    // Time-based parameters
    float time = iTime * 0.5;
    float speed = 0.1;
    float scale = 10.0;

    // Cloud parameters
    float cloudScale = 0.2;
    float cloudDetail = 10.0;

    // Calculate cloud noise
    vec2 cloudUv = uv * scale;
    cloudUv.x += time * speed;
    float cloudNoise = fract(sin(cloudUv.x * 12.9898 + cloudUv.y * 78.233) * 43758.5453);

    // Create cloud shape
    float cloudShape = smoothstep(0.5, 0.6, cloudNoise);
    cloudShape = mix(cloudShape, 0.0, smoothstep(0.3, 0.4, abs(uv.x * 2.0 - 1.0) - 0.1));

    // Apply cloud detail
    cloudShape = mix(cloudShape, 0.0, smoothstep(0.4, 0.5, abs(uv.y * 2.0 - 1.0) - 0.1));
    cloudShape = mix(cloudShape, 0.0, smoothstep(0.4, 0.5, abs(uv.x * 2.0 - 1.0) - 0.1));

    // Color the cloud
    vec3 cloudColor = vec3(1.0, 1.0, 1.0) * cloudShape;

    // Apply fog effect
    float fog = smoothstep(0.8, 1.0, uv.y);
    cloudColor = mix(cloudColor, vec3(0.5, 0.5, 0.5), fog);

    // Output the final color
    fragColor = vec4(cloudColor, 1.0);
}