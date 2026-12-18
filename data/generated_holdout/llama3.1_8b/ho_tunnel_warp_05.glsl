void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time since the last frame
    float time = iTime * 0.1;

    // Hyperspace tunnel parameters
    float radius = 0.5;
    float speed = 2.0;

    // Calculate the distance from the center of the tunnel
    float dist = length(uv - 0.5);

    // Calculate the color based on the distance and time
    float col = sin((dist * speed + time) * 10.0) * 0.5 + 0.5;

    // Add some noise to the color
    col += sin((uv.x * 10.0 + time) * 10.0) * 0.1;

    // Output the color
    fragColor = vec4(col, col, col, 1.0);
}