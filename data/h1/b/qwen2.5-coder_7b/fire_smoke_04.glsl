void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize pixel coordinates to [0,1]
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale UV coordinates to simulate a campfire effect
    uv.x *= 2.0;
    uv.y *= 2.0;
    
    // Add some noise to simulate flickering
    float noise = fract(sin(mod(dot(uv, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
    uv += noise * 0.01;
    
    // Calculate the distance from the center
    float dist = length(uv - vec2(0.5, 0.5));
    
    // Create a radial gradient
    float fireIntensity = 1.0 - smoothstep(0.2, 0.4, dist);
    
    // Add some pulsing effect
    fireIntensity += sin(iTime * 2.0 + dist * 10.0) * 0.1;
    
    // Clamp the intensity to simulate fire
    fireIntensity = clamp(fireIntensity, 0.0, 1.0);
    
    // Set the color based on the fire intensity
    vec3 fireColor = vec3(1.0, 0.6, 0.1) * fireIntensity;
    
    // Output the final color
    fragColor = vec4(fireColor, 1.0);
}