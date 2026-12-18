void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  vec2 uv = fragCoord/iResolution.xy;
  vec3 col = vec3(0.0);

  float t = iTime * 0.1;
  float r = sin(t + uv.x * 10.0) * 0.5 + 0.5;
  float g = sin(t + uv.y * 10.0) * 0.5 + 0.5;
  float b = sin(t + uv.x * 20.0 + uv.y * 10.0) * 0.5 + 0.5;

  col = vec3(r, g, b);

  col *= 0.5 + sin(t + uv.x * 5.0 + uv.y * 5.0) * 0.5;

  col = pow(col, vec3(2.0));

  fragColor = vec4(col, 1.0);
}