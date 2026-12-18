void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time-based parameters
    float time = iTime * 0.5; // Adjust the speed of the plumes
    
    // Smoke plume parameters
    float plumeWidth = 0.05;
    float plumeHeight = 0.5;
    float plumeSpeed = 0.05;
    
    // Calculate the distance from the center of the plume
    vec2 center = vec2(0.5, 0.5);
    float dist = length(uv - center);
    
    // Calculate the height of the plume
    float plumeHeightValue = smoothstep(0.0, plumeWidth, dist) * plumeHeight;
    
    // Calculate the time-based position of the plume
    float plumeY = sin(uv.x * 10.0 + time * plumeSpeed) * plumeHeightValue;
    
    // Calculate the final color
    vec3 color = vec3(0.9, 0.8, 0.7); // Light brown color for smoke
    float opacity = smoothstep(0.0, 0.1, dist) * smoothstep(0.0, 0.5, plumeY);
    fragColor = vec4(color, opacity);
}