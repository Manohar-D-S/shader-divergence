// Main shader
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  // Normalized pixel coordinates (from 0 to 1)
  vec2 uv = fragCoord/iResolution.xy;

  // Time-based offset for chromatic aberration
  float t = iTime * 0.01;
  float caOffset = sin(t + uv.x * 10.0) * 0.01;

  // Chromatic aberration
  vec3 caColor = vec3(
    texture2D(iChannel0, uv + vec2(caOffset, 0.0)).r,
    texture2D(iChannel0, uv + vec2(0.0, caOffset)).g,
    texture2D(iChannel0, uv + vec2(caOffset, caOffset)).b
  );

  // Film grain
  float grain = sin(t + uv.x * 10.0) * 0.1;
  vec3 grainColor = vec3(
    (grain + 1.0) * 0.5,
    (grain + 1.0) * 0.5,
    (grain + 1.0) * 0.5
  );

  // Combine chromatic aberration and film grain
  vec3 color = caColor + grainColor;

  // Output color
  fragColor = vec4(color, 1.0);
}