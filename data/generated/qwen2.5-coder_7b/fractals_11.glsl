out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time in seconds
uniform vec2 iResolution; // Resolution of the output image

// Function to map a point to the unit square
vec2 mapToUnitSquare(vec2 p) {
    return (p - iResolution.xy * 0.5) / iResolution.y;
}

// Function to map a point from the unit square to the screen
vec2 mapToScreen(vec2 p) {
    return p * iResolution.y + iResolution.xy * 0.5;
}

// Function to apply a rotation transformation
vec2 rotate(vec2 p, float angle) {
    float c = cos(angle);
    float s = sin(angle);
    return vec2(p.x * c - p.y * s, p.x * s + p.y * c);
}

// Function to apply a reflection transformation
vec2 reflect(vec2 p, vec2 axis) {
    return p - 2.0 * dot(p, axis) * axis;
}

// Function to apply a scaling transformation
vec2 scale(vec2 p, float factor) {
    return p * factor;
}

// Function to apply a translation transformation
vec2 translate(vec2 p, vec2 offset) {
    return p + offset;
}

// Function to apply an IFS transformation
vec2 ifs(vec2 p) {
    float t = mod(iTime, 10.0);
    float angle = t * 0.1;
    vec2 axis = vec2(1.0, 0.0);
    vec2 offset = vec2(0.0, 0.0);
    float scale_factor = 0.5;

    // Apply a rotation
    p = rotate(p, angle);

    // Apply a reflection
    p = reflect(p, axis);

    // Apply a scaling
    p = scale(p, scale_factor);

    // Apply a translation
    p = translate(p, offset);

    return p;
}

// Main function to compute the color of the pixel
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = mapToUnitSquare(fragCoord);
    vec2 p = uv;

    // Apply the IFS transformation multiple times
    for (int i = 0; i < 10; i++) {
        p = ifs(p);
    }

    // Map the point back to the screen
    p = mapToScreen(p);

    // Compute the color based on the position
    vec3 color = vec3(0.0);
    if (p.x >= 0.0 && p.x <= iResolution.x && p.y >= 0.0 && p.y <= iResolution.y) {
        color = vec3(1.0, 0.0, 0.0);
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}