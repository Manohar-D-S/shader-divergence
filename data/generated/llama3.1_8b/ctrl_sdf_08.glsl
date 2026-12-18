// Raymarched sphere over a plane shader

// Input variables
uniform vec2 iResolution; // resolution of the current screen, in pixels
uniform float iTime; // shader playback time in seconds

// Output variable
out vec4 fragColor;

// Constants
const float PI = 3.1415926535897932384626433832795028841971693993751058209749445923078164062862089986280348253421170679;
const float EPS = 0.0001; // epsilon value for raymarching

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Ray origin and direction
    vec3 rayOrigin = vec3(0.0, 0.0, -5.0); // ray origin (camera position)
    vec3 rayDirection = normalize(vec3(uv, 1.0)); // ray direction (camera direction)

    // Raymarching parameters
    float t = 0.0; // current distance along the ray
    float maxDist = 100.0; // maximum distance to march along the ray
    bool hit = false; // flag to indicate if we hit the sphere

    // Raymarching loop
    for (int i = 0; i < 64; i++) {
        // Calculate the point on the ray at the current distance
        vec3 point = rayOrigin + t * rayDirection;

        // Calculate the distance from the point to the sphere
        float dist = length(point) - 1.0;

        // If we hit the sphere, set the flag and break the loop
        if (dist < EPS) {
            hit = true;
            break;
        }

        // If we exceeded the maximum distance, break the loop
        if (t > maxDist) {
            break;
        }

        // Increment the distance along the ray
        t += dist;
    }

    // If we hit the sphere, calculate the color
    if (hit) {
        // Calculate the normal at the point of intersection
        vec3 normal = normalize(point);

        // Calculate the color based on the normal and time
        vec3 color = vec3(
            sin(normal.x * PI + iTime),
            sin(normal.y * PI + iTime),
            sin(normal.z * PI + iTime)
        );

        // Output the color
        fragColor = vec4(color, 1.0);
    } else {
        // If we didn't hit the sphere, output a background color
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}