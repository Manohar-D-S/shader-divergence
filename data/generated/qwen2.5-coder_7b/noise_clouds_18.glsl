// Billowing Cloudscape Shader

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time varying pixel color
    vec3 col = vec3(0.0);
    
    // Scale the UV coordinates to make the clouds bigger
    uv *= 10.0;
    
    // Add some noise to create a more organic look
    uv += sin(uv * 10.0 + iTime) * 0.1;
    
    // Use a sine wave to create the billowing effect
    float cloud = sin(uv.x * 10.0 + uv.y * 10.0 + iTime) * 0.5 + 0.5;
    
    // Add some color to the clouds
    col = vec3(cloud);
    
    // Adjust the brightness and contrast
    col = mix(vec3(0.0), col, 0.8);
    
    // Output the final color
    fragColor = vec4(col, 1.0);
}