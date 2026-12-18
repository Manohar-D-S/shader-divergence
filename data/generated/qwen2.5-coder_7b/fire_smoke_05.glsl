void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float time = iTime * 0.5;

    // Smoke plume parameters
    float plumeWidth = 0.05;
    float plumeHeight = 0.5;
    float plumeSpeed = 0.05;

    // Calculate the distance from the center of the plume
    vec2 center = vec2(0.5, 0.5);
    vec2 diff = uv - center;
    float dist = length(diff);

    // Calculate the height of the plume at the current time and position
    float plumeHeightAtPos = sin(dist * 10.0 + time * plumeSpeed) * plumeHeight * 0.5;

    // Calculate the alpha value based on the distance and height
    float alpha = smoothstep(plumeHeightAtPos - plumeWidth, plumeHeightAtPos + plumeWidth, dist);

    // Color the plume
    vec3 color = vec3(0.9, 0.8, 0.7) * alpha;

    // Set the final fragment color
    fragColor = vec4(color, alpha);
}