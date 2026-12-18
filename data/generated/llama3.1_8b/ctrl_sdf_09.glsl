// Main shader for rotating cube with soft shadows
// Uses only iTime and iResolution as inputs

// Uniforms
uniform vec2 iResolution; // resolution of the current screen
uniform float iTime; // current time in seconds

// Constants
const float PI = 3.14159265359;
const float EPS = 0.0001; // epsilon for soft shadows
const int MAX_STEPS = 64; // maximum number of steps for raymarching

// Fragment shader
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  // Normalized pixel coordinates (from 0 to 1)
  vec2 uv = fragCoord / iResolution.xy;

  // Rotate the cube around the origin
  float angle = iTime * 0.1;
  vec2 center = vec2(0.5, 0.5);
  vec2 rotatedUV = (uv - center) * mat2(cos(angle), -sin(angle), sin(angle), cos(angle)) + center;

  // Raymarching parameters
  vec3 rayOrigin = vec3(0.0, 0.0, -5.0); // camera position
  vec3 rayDirection = normalize(vec3(rotatedUV, 1.0)); // ray direction
  float rayLength = 10.0; // maximum ray length

  // Raymarching loop
  float depth = 0.0;
  for (int i = 0; i < MAX_STEPS; i++) {
    // Calculate distance to the cube
    vec3 cubePosition = vec3(rotatedUV, 1.0) * 2.0 - 1.0;
    float cubeDistance = length(cubePosition) - 1.0;

    // Check for intersection with the cube
    if (cubeDistance < EPS) {
      // Calculate soft shadows
      float softShadow = 1.0;
      for (int j = 0; j < 4; j++) {
        vec3 lightDirection = normalize(vec3(0.0, 0.0, -1.0));
        vec3 lightPosition = cubePosition + lightDirection * cubeDistance;
        float lightDistance = length(lightPosition);
        softShadow *= smoothstep(0.0, 1.0, lightDistance / (cubeDistance + EPS));
      }
      // Output color
      fragColor = vec4(softShadow * vec3(1.0, 0.0, 0.0), 1.0);
      return;
    }

    // Move the ray forward
    rayOrigin += rayDirection * cubeDistance;
    depth += cubeDistance;
  }

  // No intersection found, output background color
  fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}