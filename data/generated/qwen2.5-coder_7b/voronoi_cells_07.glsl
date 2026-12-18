// GLSL shader for moving Worley noise cells

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Get the resolution of the screen
    vec2 iResolution = vec2(800.0, 600.0);
    
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time-based offset to create moving effect
    float timeOffset = iTime * 0.5;
    
    // Scale the UV coordinates to create larger cells
    uv *= 10.0;
    
    // Add time offset to UV coordinates to move cells
    uv += timeOffset;
    
    // Calculate the distance to the nearest cell center
    vec2 grid = floor(uv);
    vec2 cell = uv - grid;
    vec2 nearest = vec2(1e9);
    
    // Calculate the distance to the nearest point in each of the 8 cells around the current cell
    for (int j = -1; j <= 1; j++)
    {
        for (int i = -1; i <= 1; i++)
        {
            vec2 offset = vec2(float(i), float(j));
            vec2 point = offset + vec2(rand(grid + offset), rand(grid + offset + vec2(1.0, 0.0)));
            vec2 diff = point - cell;
            float dist = length(diff);
            nearest = min(nearest, dist);
        }
    }
    
    // Calculate the final color based on the distance to the nearest cell center
    vec3 color = vec3(1.0) - smoothstep(0.0, 0.1, nearest);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Helper function to generate pseudo-random numbers
float rand(vec2 co)
{
    return fract(sin(dot(co.xy, vec2(12.9898, 78.233))) * 43758.5453);
}