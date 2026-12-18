// Simple Perlin noise function
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    vec2 u = i + vec2(0.0, 1.0);
    vec2 v = i + vec2(1.0, 0.0);
    vec2 w = i + vec2(1.0, 1.0);
    return mix(mix(dot(f, vec2(12.9898, 78.233)), dot(u, vec2(12.9898, 78.233)), f.x), mix(dot(v, vec2(12.9898, 78.233)), dot(w, vec2(12.9898, 78.233)), f.x), f.y);
}

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float offset = 0.0;

    // Create a cloud-like pattern
    float cloud = 0.0;
    for (int i = 0; i < 4; i++) {
        float n = noise(uv * scale + time + float(i) * 0.1);
        cloud += n * (1.0 - abs(n)) * 2.0;
        scale *= 2.0;
    }

    // Apply a smooth step to create a more natural look
    cloud = smoothstep(0.0, 1.0, cloud);

    // Color the cloud
    vec3 color = vec3(cloud, cloud * 0.8, cloud * 0.6);

    // Add some ambient light
    color += vec3(0.1, 0.1, 0.1);

    // Set the final color
    fragColor = vec4(color, 1.0);
}