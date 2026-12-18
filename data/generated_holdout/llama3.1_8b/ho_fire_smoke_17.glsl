void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time is used to animate the smoke
    float t = iTime * 0.1;

    // Smoke plume parameters
    vec2 smokePos = vec2(0.5, 0.5);
    float smokeSize = 0.2;
    float smokeSpeed = 0.01;

    // Calculate the distance from the smoke plume
    float d = distance(uv, smokePos);

    // Smoke color
    vec3 smokeColor = vec3(0.5, 0.5, 0.5);

    // Animate the smoke
    float a = sin((d - t) * 10.0) * 0.5 + 0.5;
    vec3 col = mix(vec3(0.0), smokeColor, a);

    // Add some noise to the smoke
    col += 0.1 * sin((d + t) * 10.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}