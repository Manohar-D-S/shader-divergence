void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float t = iTime * 0.5; // Adjust the speed of the clouds

    // Cloud parameters
    float cloudScale = 100.0; // Scale of the cloud pattern
    float cloudSpeed = 0.5; // Speed of the cloud movement

    // Generate a noise pattern for the clouds
    vec2 noiseUV = uv * cloudScale + t * cloudSpeed;
    float noise = fract(sin(dot(noiseUV, vec2(12.9898, 78.233))) * 43758.5453);

    // Create a rolling effect
    float roll = sin(uv.x * 100.0 + t * 0.5) * 0.5 + 0.5;

    // Combine the noise and roll to create the cloud effect
    float cloud = noise * roll;

    // Color the cloud
    vec3 cloudColor = vec3(1.0, 1.0, 1.0) * cloud;

    // Set the fragment color
    fragColor = vec4(cloudColor, 1.0);
}