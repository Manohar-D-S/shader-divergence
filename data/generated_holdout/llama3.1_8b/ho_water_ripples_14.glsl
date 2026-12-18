void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Raindrop parameters
    float raindropSize = 0.1;
    float raindropSpeed = 0.5;
    float raindropLifetime = 2.0;

    // Calculate raindrop position
    float raindropX = sin(t * raindropSpeed) * (raindropSize + sin(t * raindropSpeed) * 0.1);
    float raindropY = cos(t * raindropSpeed) * (raindropSize + cos(t * raindropSpeed) * 0.1);

    // Calculate distance from raindrop to pixel
    float distance = length((uv - vec2(raindropX, raindropY)) * iResolution.xy);

    // Calculate raindrop age
    float raindropAge = t - (raindropX + raindropY) / (raindropSize + 0.1);

    // Color the pixel based on raindrop age and distance
    float color = 0.0;
    if (distance < raindropSize) {
        color = 1.0 - (raindropAge / raindropLifetime);
    } else if (distance < raindropSize + 0.1) {
        color = 1.0 - (raindropAge / raindropLifetime) * (distance / (raindropSize + 0.1));
    }

    // Output color
    fragColor = vec4(color, color, color, 1.0);
}