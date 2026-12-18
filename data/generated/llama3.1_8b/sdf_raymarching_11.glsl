// Shader for a raymarched blobby metaball scene

// Uniforms
uniform vec2 iResolution; // resolution of the current screen, in pixels
uniform float iTime; // time in seconds

// Constants
const float MAX_DIST = 100.0; // maximum distance to march
const float MIN_DIST = 0.01; // minimum distance to march
const int MAX_STEPS = 64; // maximum number of steps to march

// Function to calculate the distance to the metaball
float metaball(vec3 p) {
    // Define the metaball's position, size, and strength
    vec3 center = vec3(0.0, 0.0, 0.0);
    float radius = 1.0;
    float strength = 10.0;

    // Calculate the distance to the metaball
    float d = length(p - center);
    return strength * (radius - d);
}

// Function to calculate the distance to the scene
float scene(vec3 p) {
    // Calculate the distance to the metaball
    float d = metaball(p);

    // If the distance is less than the minimum distance, return the minimum distance
    if (d < MIN_DIST) {
        return MIN_DIST;
    }

    // Otherwise, return the distance
    return d;
}

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Calculate the ray's origin and direction
    vec2 uv = fragCoord / iResolution.xy;
    vec3 rayOrigin = vec3(0.0, 0.0, -5.0);
    vec3 rayDir = normalize(vec3(uv, 1.0));

    // Initialize the distance and step count
    float dist = 0.0;
    int stepCount = 0;

    // Raymarch the scene
    for (int i = 0; i < MAX_STEPS; i++) {
        // Calculate the point in 3D space
        vec3 p = rayOrigin + rayDir * dist;

        // Calculate the distance to the scene
        float d = scene(p);

        // If the distance is greater than the maximum distance, exit the loop
        if (d > MAX_DIST) {
            break;
        }

        // Otherwise, update the distance and step count
        dist += d;
        stepCount++;
    }

    // Calculate the final color
    vec3 col = vec3(0.0);
    if (stepCount < MAX_STEPS) {
        col = vec3(1.0, 0.0, 0.0); // red color for the metaball
    }

    // Output the final color
    fragColor = vec4(col, 1.0);
}