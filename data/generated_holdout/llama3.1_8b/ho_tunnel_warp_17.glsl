void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Hyperspace tunnel parameters
    float radius = 0.5;
    float speed = 2.0;

    // Calculate the distance from the center of the tunnel
    float d = length(uv - 0.5);

    // Calculate the color based on the distance and time
    float a = sin((d - radius) * speed + t);
    float b = sin((d + radius) * speed + t);
    float c = sin((d - radius) * speed + t + 0.5);
    float d2 = sin((d + radius) * speed + t + 0.5);

    // Combine the colors using a mix of sine and cosine functions
    float col = mix(a, b, 0.5) + mix(c, d2, 0.5);

    // Add some noise to the color
    col += sin(col * 10.0 + t) * 0.1;

    // Output the final color
    fragColor = vec4(vec3(col), 1.0);
}