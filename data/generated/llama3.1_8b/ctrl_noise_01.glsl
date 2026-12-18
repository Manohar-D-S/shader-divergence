void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  // Normalized pixel coordinates (from 0 to 1)
  vec2 uv = fragCoord/iResolution.xy;

  // Time-based noise scale
  float time = iTime * 0.01;

  // Soft FBMC parameters
  float lacunarity = 2.0;
  float gain = 0.5;
  float octaves = 6.0;

  // Initialize noise value
  float noise = 0.0;

  // Loop through octaves
  for (int i = 0; i < int(octaves); i++) {
    // Calculate frequency and amplitude
    float freq = pow(lacunarity, float(i));
    float amp = pow(gain, float(i));

    // Calculate noise value
    noise += amp * fbm(uv * freq + time, 6.0);

    // Add some randomness to the noise value
    noise += 0.1 * sin(time * freq);
  }

  // Map noise value to color
  noise = (noise + 1.0) * 0.5;
  vec3 col = vec3(noise);

  // Output color
  fragColor = vec4(col, 1.0);
}

// Simple 1D FBMC function
float fbm(vec2 p, float octaves) {
  float sum = 0.0;
  float amp = 1.0;
  float freq = 1.0;

  for (int i = 0; i < int(octaves); i++) {
    sum += amp * sin(freq * p.x);
    amp *= 0.5;
    freq *= 2.0;
  }

  return sum;
}