void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Calculate the height of the smoke plume
    float h = sin(iTime * 0.1 + uv.x * 10.0) * 0.5 + 0.5;

    // Calculate the color of the smoke plume
    col = vec3(0.5, 0.5, 0.5) * (1.0 - h);

    // Add some noise to the color to give it a more organic look
    col += sin(iTime * 0.1 + uv.y * 10.0) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}