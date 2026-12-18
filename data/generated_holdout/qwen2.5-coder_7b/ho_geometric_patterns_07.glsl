void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 color = vec3(0.0);

    // Circle parameters
    float radius = 0.5;
    float lineWidth = 0.01;

    // Calculate the distance from the center
    float dist = length(uv - vec2(0.5));

    // Calculate the number of concentric circles
    int numCircles = 10;

    // Loop through each circle
    for (int i = 0; i < numCircles; i++)
    {
        // Calculate the radius of the current circle
        float currentRadius = radius - float(i) * (radius / float(numCircles));

        // Calculate the width of the current circle
        float currentLineWidth = lineWidth + float(i) * (lineWidth / float(numCircles));

        // Calculate the distance from the current circle
        float currentDist = abs(dist - currentRadius);

        // Check if the pixel is within the current circle
        if (currentDist < currentLineWidth)
        {
            // Set the color to a gradient based on the circle index
            color += vec3(float(i) / float(numCircles), 0.0, 1.0 - float(i) / float(numCircles));
        }
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}