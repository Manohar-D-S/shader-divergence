void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Raymarch parameters
    float marchSteps = 64.0;
    float marchDistance = 0.0;
    vec3 rayOrigin = vec3(0.0);
    vec3 rayDirection = vec3(0.0);

    // Raymarch loop
    for (int i = 0; i < int(marchSteps); i++) {
        // Calculate ray position
        vec3 rayPos = rayOrigin + rayDirection * marchDistance;

        // Check if we're inside the sphere
        float sphereDistance = length(rayPos) - 0.5;
        if (sphereDistance < 0.0) {
            // If we're inside the sphere, calculate the normal
            vec3 sphereNormal = normalize(rayPos);
            // Calculate the color based on the normal and time
            vec3 color = vec3(sphereNormal.x + sin(t), sphereNormal.y + cos(t), sphereNormal.z + sin(t));
            fragColor = vec4(color, 1.0);
            return;
        }

        // If we're not inside the sphere, move the ray forward
        marchDistance += sphereDistance;
    }

    // If we didn't hit the sphere, the color is black
    fragColor = vec4(0.0);
}