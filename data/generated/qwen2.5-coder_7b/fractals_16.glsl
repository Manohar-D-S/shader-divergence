// Shadertoy Inputs
uniform float iTime;       // Time in seconds since shader start
uniform vec2 iResolution;  // Resolution of the output image

// Mandelbrot Function
vec4 mandelbrot(vec2 c) {
    vec2 z = vec2(0.0);
    int iterations = 0;
    const int maxIterations = 256;
    
    for (int i = 0; i < maxIterations; i++) {
        z = vec2(z.x * z.x - z.y * z.y + c.x, 2.0 * z.x * z.y + c.y);
        if (length(z) > 2.0) {
            iterations = i;
            break;
        }
    }
    
    float t = float(iterations) / float(maxIterations);
    vec3 color = vec3(t, t * t, t * t * t);
    return vec4(color, 1.0);
}

// Main Image Function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;
    
    // Zoom and Pan
    float zoom = 1.0 + sin(iTime) * 0.5;
    float panX = cos(iTime) * 0.5;
    float panY = sin(iTime) * 0.5;
    uv = (uv - vec2(panX, panY)) / zoom;
    
    // Mandelbrot Set
    vec4 color = mandelbrot(uv);
    
    // Output Color
    fragColor = color;
}

// Main Function
void main() {
    vec4 fragColor;
    vec2 fragCoord = gl_FragCoord.xy;
    mainImage(fragColor, fragCoord);
    gl_FragColor = fragColor;
}