void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Water surface
    float water = sin(uv.y * 10.0 + t) * 0.5 + 0.5;

    // Rain drop simulation
    float rainDrop = 0.0;
    for (int i = 0; i < 10; i++) {
        float dropSize = 0.1 + sin(uv.x * 10.0 + t + float(i)) * 0.1;
        float dropPos = sin(uv.x * 10.0 + t + float(i)) * 0.5 + 0.5;
        rainDrop += smoothstep(dropPos - dropSize/2.0, dropPos + dropSize/2.0, water);
    }

    // Color
    vec3 col = vec3(0.0);
    col += vec3(0.1, 0.2, 0.3) * rainDrop; // blue-ish color for rain drops
    col += vec3(0.5, 0.5, 0.5) * (1.0 - rainDrop); // gray-ish color for water

    // Output
    fragColor = vec4(col, 1.0);
}