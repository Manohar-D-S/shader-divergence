void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Resolution
    vec2 iResolution = vec2(800.0, 600.0);
    
    // Time
    float iTime = 0.0;
    
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;
    
    // Chromatic aberration parameters
    float aberrationAmount = 0.005;
    vec3 chromaticAberration = vec3(
        texture2D(iChannel0, uv + vec2(-aberrationAmount, 0.0)).rgb,
        texture2D(iChannel0, uv).rgb,
        texture2D(iChannel0, uv + vec2(aberrationAmount, 0.0)).rgb
    );
    
    // Film grain parameters
    float grainIntensity = 0.005;
    vec3 filmGrain = vec3(rand(fragCoord + iTime));
    
    // Combine chromatic aberration and film grain
    fragColor = vec4(chromaticAberration + filmGrain * grainIntensity, 1.0);
}

// Helper function to generate pseudo-random numbers
float rand(vec2 co) {
    return fract(sin(dot(co.xy, vec2(12.9898, 78.233))) * 43758.5453);
}