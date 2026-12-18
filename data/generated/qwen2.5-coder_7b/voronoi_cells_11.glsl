out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time in seconds
uniform vec2 iResolution; // Resolution of the output image

// Function to calculate the distance to the nearest point in a set
float nearestPoint(vec2 p, vec2 grid, float radius) {
    vec2 gridPoint = floor(p / grid) * grid;
    vec2 nearest = gridPoint + radius * normalize(p - gridPoint);
    return length(p - nearest);
}

// Function to calculate Worley noise
float worley(vec2 p, float radius) {
    float minDist = 1.0;
    vec2 grid = vec2(10.0, 10.0); // Grid size for Worley noise

    for (float y = -1.0; y <= 1.0; y++) {
        for (float x = -1.0; x <= 1.0; x++) {
            vec2 offset = vec2(x, y) * grid;
            minDist = min(minDist, nearestPoint(p + offset, grid, radius));
        }
    }

    return minDist;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv -= 0.5; // Center the UV coordinates
    uv.x *= iResolution.x / iResolution.y; // Aspect ratio correction

    // Calculate the radius based on time
    float radius = 0.1 + 0.1 * sin(iTime);

    // Calculate Worley noise
    float noise = worley(uv * 10.0 + iTime * 0.5, radius);

    // Map the noise value to a color
    vec3 color = vec3(noise);

    // Output the color
    fragColor = vec4(color, 1.0);
}