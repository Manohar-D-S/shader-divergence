uniform vec2 iResolution; // Resolution of the output image
uniform float iTime; // Time in seconds

// Perlin noise function
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    vec2 u = f * f;
    vec2 v = 1.0 - u;
    vec2 w = v * v;
    vec2 x = u * v;
    vec2 y = u * w;
    vec2 z = v * w;
    return dot(vec2(dot(x, vec2(12.9898, 78.233)), dot(y, vec2(45.5445, 32.4353))), vec2(123.4567, 87.6543));
}

// Main image function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.x -= 0.5;
    uv.y -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float cloudiness = 0.5;

    // Generate cloud pattern
    float cloud = 0.0;
    for (int i = -1; i <= 1; i++) {
        for (int j = -1; j <= 1; j++) {
            vec2 offset = vec2(float(i), float(j)) * scale;
            cloud += noise(uv + offset + time);
        }
    }
    cloud /= 9.0;

    // Apply cloudiness and color
    cloud = smoothstep(0.0, cloudiness, cloud);
    vec3 color = vec3(cloud);

    // Add some ambient light
    color += vec3(0.1);

    // Set the final fragment color
    fragColor = vec4(color, 1.0);
}