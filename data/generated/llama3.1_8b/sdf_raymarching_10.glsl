// Main shader for raymarched torus with simple lighting

// Input variables
uniform vec2 iResolution; // resolution of the screen
uniform float iTime; // current time

// Raymarching parameters
const float MAX_DIST = 100.0;
const float MIN_DIST = 0.0;
const float EPS = 0.001;

// Torus parameters
const float R = 1.0; // major radius
const float r = 0.5; // minor radius

// Lighting parameters
const vec3 LIGHT_DIR = vec3(0.0, 0.0, 1.0); // light direction
const vec3 LIGHT_COLOR = vec3(1.0, 1.0, 1.0); // light color

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  // Normalized pixel coordinates (from 0 to 1)
  vec2 uv = fragCoord/iResolution.xy;

  // Ray origin
  vec3 ro = vec3(0.0, 0.0, -5.0); // camera position

  // Ray direction
  vec3 rd = normalize(vec3(uv, 1.0)); // ray direction

  // Raymarching variables
  float t = 0.0;
  vec3 p = ro;
  vec3 col = vec3(0.0);

  // Raymarching loop
  for (int i = 0; i < 64; i++) {
    // Torus equation
    float q = length(p.xz) - R;
    float s = length(p.y - r * sin(q));
    float dist = s;

    // Check if we're inside the torus
    if (dist < EPS) {
      // Lighting
      vec3 n = normalize(vec3(p.xz, r * cos(q)));
      float diffuse = max(0.0, dot(n, LIGHT_DIR));
      col = LIGHT_COLOR * diffuse;
      break;
    }

    // Check if we've reached the maximum distance
    if (dist > MAX_DIST) {
      col = vec3(0.0);
      break;
    }

    // Move to the next point
    t += dist;
    p = ro + rd * t;
  }

  // Output the final color
  fragColor = vec4(col, 1.0);
}