void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // iResolution is the resolution of the output image
    vec2 iResolution = iResolution.xy;
    // iTime is the current time in seconds
    float iTime = iTime;

    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and translate the coordinates to fit the Julia set
    uv = uv * 4.0 - 2.0;
    uv.x += sin(iTime) * 0.5; // Add a time-based translation for animation

    // Julia set parameters
    complex c = complex(-0.7, 0.28); // You can change this to animate different Julia sets
    complex z = complex(uv.x, uv.y);

    // Maximum number of iterations
    int maxIter = 256;
    float iter = 0.0;

    // Iterate the Julia set function
    for (int i = 0; i < maxIter; i++) {
        z = z * z + c;
        if (length(z) > 2.0) {
            iter = float(i);
            break;
        }
    }

    // Normalize the iteration count
    iter /= float(maxIter);

    // Color mapping
    vec3 col = vec3(0.0);
    col.r = sin(iter * 10.0) * 0.5 + 0.5;
    col.g = cos(iter * 10.0) * 0.5 + 0.5;
    col.b = sin(iter * 15.0) * 0.5 + 0.5;

    // Output the final color
    fragColor = vec4(col, 1.0);
}

// Helper function to represent complex numbers
struct complex {
    float real;
    float imag;
};

complex operator+(complex a, complex b) {
    return complex(a.real + b.real, a.imag + b.imag);
}

complex operator*(complex a, complex b) {
    return complex(a.real * b.real - a.imag * b.imag, a.real * b.imag + a.imag * b.real);
}

float length(complex z) {
    return sqrt(z.real * z.real + z.imag * z.imag);
}