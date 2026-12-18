void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time-based animation
    float time = iTime * 0.5;
    
    // Scale the UV coordinates to create a more dynamic effect
    uv.x *= 2.0;
    uv.y *= 2.0;
    
    // Create a radial gradient
    float dist = length(uv - vec2(0.5, 0.5));
    float radialGradient = smoothstep(0.4, 0.6, dist);
    
    // Create a flickering effect
    float flicker = sin(time * 10.0 + uv.x * 100.0) * 0.5 + 0.5;
    
    // Create a flame-like shape
    float flameShape = smoothstep(0.0, 0.1, uv.y - radialGradient * 0.5);
    
    // Combine the effects
    float flame = radialGradient * flicker * flameShape;
    
    // Create a color gradient for the flame
    vec3 flameColor = vec3(1.0, 0.5, 0.0) * flame;
    
    // Add some noise for a more realistic effect
    float noise = fract(sin(mod(dot(uv * 100.0, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
    flameColor += noise * 0.1;
    
    // Set the final color
    fragColor = vec4(flameColor, 1.0);
}