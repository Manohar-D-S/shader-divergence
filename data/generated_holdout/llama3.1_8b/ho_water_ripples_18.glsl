void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float t = iTime * 0.1;

    // Water surface height
    float h = sin(uv.y * 10.0 + t) * 0.1;

    // Raindrop size and speed
    float r = 0.05;
    float s = 0.1;

    // Calculate raindrop position
    vec2 rp = vec2(sin(t + uv.x * 10.0), sin(t + uv.y * 10.0));

    // Check if raindrop is within the water surface
    if (length(rp - vec2(0.5, h)) < r)
    {
        // Calculate color based on raindrop size and speed
        float c = (length(rp - vec2(0.5, h)) / r) * 0.5 + 0.5;
        fragColor = vec4(vec3(c), 1.0);
    }
    else
    {
        // Color of the water surface
        fragColor = vec4(vec3(0.1, 0.2, 0.3), 1.0);
    }
}