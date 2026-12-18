uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord / iResolution.xy;

    // Calculate the distance from the center of the screen
    float dist = length(uv - 0.5);

    // Calculate the angle of the tunnel
    float angle = atan(uv.y, uv.x);

    // Calculate the color of the tunnel based on the distance and angle
    vec3 col = vec3(
        sin(angle + iTime * 0.1) * 0.5 + 0.5,
        sin(angle + iTime * 0.2) * 0.5 + 0.5,
        sin(angle + iTime * 0.3) * 0.5 + 0.5
    );

    // Add some noise to the color to create a more interesting effect
    col += sin(dist * 10.0 + iTime * 0.1) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}