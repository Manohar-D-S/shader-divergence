// Shadertoy-compatible GLSL shader for procedural clouds
// Author: Your Name
// License: MIT

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time-based parameters
    float t = iTime * 0.5;
    
    // Cloud parameters
    float cloudScale = 0.1;
    float cloudSpeed = 0.05;
    float cloudContrast = 2.0;
    
    // Generate a cloud pattern
    vec2 cloudUV = uv * cloudScale;
    cloudUV.x += t * cloudSpeed;
    float cloud = sin(cloudUV.x * 10.0) * cos(cloudUV.y * 10.0) * cloudContrast;
    
    // Apply a smooth step to create a more natural cloud appearance
    cloud = smoothstep(0.0, 1.0, cloud);
    
    // Invert the cloud for a more realistic appearance
    cloud = 1.0 - cloud;
    
    // Set the fragment color
    fragColor = vec4(cloud, cloud, cloud, 1.0);
}