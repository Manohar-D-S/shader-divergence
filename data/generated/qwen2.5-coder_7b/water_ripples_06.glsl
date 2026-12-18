void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // iResolution is the resolution of the output image
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y coordinate to match the standard UV coordinate system

    // iTime is the time in seconds since the shader started
    float time = iTime;

    // Water parameters
    float waterHeight = 0.5; // Height of the water surface
    float waterWidth = 1.0; // Width of the water surface
    float waterSpeed = 0.5; // Speed of the water ripples

    // Rain parameters
    float rainSpeed = 5.0; // Speed of the raindrops
    float rainSize = 0.05; // Size of the raindrops

    // Calculate the water ripple effect
    float ripple = sin(uv.x * waterWidth + uv.y * waterWidth * 0.5 + time * waterSpeed) * 0.02;

    // Calculate the raindrop effect
    float rain = smoothstep(0.0, 1.0, uv.y - time * rainSpeed - ripple);
    rain = smoothstep(0.0, 1.0, rain - rainSize);

    // Combine the water and rain effects
    vec3 color = vec3(0.0, 0.0, 1.0) * rain; // Blue color for raindrops

    // Add some ambient light
    color += vec3(0.1, 0.1, 0.1);

    // Output the final color
    fragColor = vec4(color, 1.0);
}