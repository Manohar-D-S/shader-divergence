void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Raindrop parameters
    float raindropSize = 0.1;
    float raindropSpeed = 0.5;

    // Calculate raindrop position
    float raindropX = sin(t) * raindropSpeed;
    float raindropY = cos(t) * raindropSpeed;

    // Calculate distance from raindrop to current pixel
    float dist = length((uv - vec2(raindropX, raindropY)) / raindropSize);

    // Alpha value based on distance
    float alpha = smoothstep(0.0, 1.0, dist);

    // Color based on alpha value
    vec3 col = vec3(0.0);
    col += alpha * vec3(0.1, 0.2, 0.3); // Blue-ish color for raindrop

    // Add some noise to the color
    col += sin(t + uv.x * 10.0 + uv.y * 20.0) * 0.05;

    // Output color
    fragColor = vec4(col, alpha);
}