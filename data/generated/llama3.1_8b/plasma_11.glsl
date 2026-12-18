void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  vec2 uv = fragCoord/iResolution.xy;
  uv -= 0.5;
  uv *= 2.0;

  float time = iTime * 0.01;

  float freq = 10.0;
  float amp = 0.5;
  float phase = sin(time * freq) * 0.5 + 0.5;

  vec3 col = vec3(0.0);

  for (int i = 0; i < 10; i++) {
    float r = sin((uv.x + phase) * freq + i * 0.1);
    float g = sin((uv.y + phase) * freq + i * 0.1);
    float b = sin((uv.x + phase + 0.1) * freq + i * 0.1);
    col += vec3(r, g, b) * amp;
  }

  col = pow(col, vec3(2.0));
  col = mix(vec3(0.0), col, 0.5 + 0.5 * sin(time * 10.0));

  fragColor = vec4(col, 1.0);
}