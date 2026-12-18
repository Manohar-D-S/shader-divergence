void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y-axis to match the Shadertoy coordinate system

    float time = iTime * 0.5; // Adjust the speed of the clouds
    float scale = 10.0; // Scale of the cloud pattern

    // Generate a procedural cloud pattern
    float cloud = 0.0;
    for (float x = -1.0; x <= 1.0; x += 0.1) {
        for (float y = -1.0; y <= 1.0; y += 0.1) {
            vec2 cloudUV = uv + vec2(x, y) * scale;
            cloud += sin(cloudUV.x * 10.0 + time) * cos(cloudUV.y * 10.0 + time) * 0.5;
        }
    }
    cloud = abs(cloud) * 2.0 - 1.0; // Normalize the cloud value

    // Apply a smooth step function to create a more natural cloud appearance
    cloud = smoothstep(-0.2, 0.2, cloud);

    // Set the fragment color based on the cloud value
    fragColor = vec4(cloud, cloud, cloud, 1.0);
}