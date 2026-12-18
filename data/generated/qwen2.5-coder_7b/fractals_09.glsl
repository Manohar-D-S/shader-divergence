out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and translate to the complex plane
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Julia set parameters
    complex c = vec2(-0.7, 0.28); // Change this to animate the Julia set
    complex z = uv;
    int maxIter = 256;
    bool inSet = true;

    // Iterate to determine if the point is in the Julia set
    for (int i = 0; i < maxIter; i++) {
        z = z * z + c;
        if (length(z) > 2.0) {
            inSet = false;
            break;
        }
    }

    // Color mapping
    vec3 color = vec3(0.0);
    if (inSet) {
        color = vec3(0.0, 0.0, 0.0); // Black for points in the set
    } else {
        float t = float(i) / float(maxIter);
        color = vec3(t, t * t, t * t * t); // Smooth color gradient
    }

    // Apply gamma correction
    color = pow(color, vec3(1.0 / 2.2));

    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Helper function to represent complex numbers
struct complex {
    float real;
    float imag;
};

// Overload addition for complex numbers
complex operator+(complex a, complex b) {
    return complex(a.real + b.real, a.imag + b.imag);
}

// Overload multiplication for complex numbers
complex operator*(complex a, complex b) {
    return complex(a.real * b.real - a.imag * b.imag, a.real * b.imag + a.imag * b.real);
}

// Overload length for complex numbers
float length(complex z) {
    return sqrt(z.real * z.real + z.imag * z.imag);
}