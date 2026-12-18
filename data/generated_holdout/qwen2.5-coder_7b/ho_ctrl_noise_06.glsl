// Shadertoy-compatible GLSL shader for a rolling bank of procedural clouds
// Only iTime and iResolution are used as inputs

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y coordinate

    // Time-based parameters
    float time = iTime * 0.5; // Adjust speed of the clouds

    // Cloud parameters
    float cloudScale = 100.0; // Scale of the cloud pattern
    float cloudSpeed = 0.5; // Speed of the cloud movement

    // Calculate the cloud pattern
    vec2 cloudUv = uv * cloudScale - time * cloudSpeed;
    float cloud = sin(cloudUv.x) * cos(cloudUv.y) * 0.5 + 0.5;

    // Apply a smooth step to create a more natural cloud appearance
    cloud = smoothstep(0.4, 0.6, cloud);

    // Set the color of the cloud
    vec3 cloudColor = vec3(1.0, 1.0, 1.0) * cloud;

    // Set the background color
    vec3 backgroundColor = vec3(0.2, 0.2, 0.2);

    // Mix the cloud color with the background color
    fragColor = vec4(mix(backgroundColor, cloudColor, cloud), 1.0);
}