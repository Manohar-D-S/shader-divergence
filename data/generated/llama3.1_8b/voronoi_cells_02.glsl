void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  // Normalized pixel coordinates (from 0 to 1)
  vec2 uv = fragCoord/iResolution.xy;

  // Seed the random number generator with time
  vec2 seed = vec2(iTime, 0.0);

  // Calculate the distance to the nearest point
  vec2 p = floor(uv * 10.0) + seed;
  float d = length(p - uv * 10.0);

  // Calculate the distance to the next nearest point
  vec2 p2 = p + vec2(1.0, 0.0);
  float d2 = length(p2 - uv * 10.0);

  // Use the distance to the next nearest point to create a crystal-like effect
  float crystal = smoothstep(0.0, 0.1, d2 - d);

  // Map the crystal value to a color
  vec3 col = vec3(crystal);

  // Output the final color
  fragColor = vec4(col, 1.0);
}