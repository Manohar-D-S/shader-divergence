out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;
    
    // Time-based rotation
    float angle = iTime * 0.5;
    mat2 rot = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    
    // Apply rotation to the UV coordinates
    uv = rot * (uv - 0.5) + 0.5;
    
    // Distortion effect
    float dist = length(uv - 0.5);
    uv = uv + (uv - 0.5) * sin(dist * 10.0) * 0.1;
    
    // Color based on the distance from the center
    vec3 color = vec3(0.0);
    color.r = smoothstep(0.3, 0.4, dist);
    color.g = smoothstep(0.4, 0.5, dist);
    color.b = smoothstep(0.5, 0.6, dist);
    
    // Slightly darken the edges
    color *= smoothstep(0.0, 0.1, dist);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}