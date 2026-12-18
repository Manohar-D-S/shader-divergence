out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time in seconds
uniform vec2 iResolution; // Resolution of the output image

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Polar coordinates
    float angle = atan(uv.y - 0.5, uv.x - 0.5);
    float radius = length(uv - vec2(0.5, 0.5));

    // Twist factor
    float twist = sin(iTime * 2.0 + angle * 10.0) * 0.1;

    // Twisted polar coordinates
    vec2 twistedUv = vec2(
        cos(angle + twist) * radius + 0.5,
        sin(angle + twist) * radius + 0.5
    );

    // Color based on the twisted polar coordinates
    vec3 color = vec3(twistedUv.x, twistedUv.y, 0.0);

    // Slightly darken the edges
    float edge = smoothstep(0.0, 0.01, radius);
    color *= 1.0 - edge;

    // Output the final color
    fragColor = vec4(color, 1.0);
}