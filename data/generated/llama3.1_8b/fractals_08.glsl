// Shader for zooming Mandelbrot set

// Input variables
uniform vec2 iResolution; // resolution of the current screen, in pixels
uniform float iTime; // shader playback time (in seconds)

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  // Normalized pixel coordinates (from 0 to 1)
  vec2 uv = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;

  // Initial values
  float cx = 0.0;
  float cy = 0.0;
  float zoom = 1.0;
  float maxIter = 256.0;

  // Calculate zoom and center based on time
  cx = 0.5 * (sin(iTime * 0.1) + 1.0);
  cy = 0.5 * (cos(iTime * 0.1) + 1.0);
  zoom = 1.0 / (1.0 + sin(iTime * 0.01));

  // Mandelbrot iteration
  float x = 0.0;
  float y = 0.0;
  float z = 0.0;
  float c = 0.0;
  int i = 0;
  for (i = 0; i < maxIter; i++) {
    c = (x * x + y * y) - cx;
    y = 2.0 * x * y + cy;
    x = c;
    z = (x * x + y * y);
    if (z > 4.0) break;
  }

  // Color based on iteration count
  float r = 0.0;
  float g = 0.0;
  float b = 0.0;
  if (i < maxIter) {
    r = float(i) / maxIter;
    g = float(i) / maxIter;
    b = float(i) / maxIter;
  } else {
    r = 0.0;
    g = 0.0;
    b = 0.0;
  }

  // Output color
  fragColor = vec4(r, g, b, 1.0);
}