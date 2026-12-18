void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Get the aspect ratio of the screen
    vec2 iResolution = vec2(1024.0, 768.0); // Replace with actual iResolution if needed
    float aspect = iResolution.x / iResolution.y;

    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and translate the coordinates to fit the Mandelbrot set
    uv.x = (uv.x - 0.5) * aspect * 3.0 - 1.5;
    uv.y = (uv.y - 0.5) * 2.0;

    // Zoom and pan based on time
    uv.x *= 1.0 + sin(iTime * 0.5) * 0.5;
    uv.y *= 1.0 + cos(iTime * 0.5) * 0.5;

    // Initialize the complex number z and the constant c
    vec2 z = vec2(0.0, 0.0);
    vec2 c = uv;

    // Maximum number of iterations
    int maxIter = 256;

    // Iterate to determine if the point belongs to the Mandelbrot set
    int iter = 0;
    for (int i = 0; i < maxIter; i++)
    {
        // Compute z = z^2 + c
        vec2 z2 = z * z;
        z = vec2(z2.x - z2.y, 2.0 * z2.x * z2.y) + c;

        // Check if the magnitude of z exceeds 2
        if (length(z) > 2.0)
        {
            iter = i;
            break;
        }
    }

    // Calculate the color based on the number of iterations
    float t = float(iter) / float(maxIter);
    vec3 color = vec3(0.0);

    // Use a simple gradient for the color
    if (iter < maxIter)
    {
        color = vec3(t, 0.0, 1.0 - t);
    }
    else
    {
        color = vec3(0.0, 0.0, 0.0);
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}