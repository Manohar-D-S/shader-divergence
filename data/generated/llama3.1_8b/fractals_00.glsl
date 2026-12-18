void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  vec2 uv = fragCoord/iResolution.xy;
  vec2 center = vec2(0.0, 0.0);
  float zoom = 1.0 + 0.5*sin(iTime);
  vec2 p = uv * zoom + center;

  float maxIter = 256.0;
  float iter = 0.0;

  for (float i = 0.0; i < maxIter; i++) {
    float x = p.x;
    float y = p.y;
    float x2 = x * x;
    float y2 = y * y;
    float x4 = x2 * x2;
    float y4 = y2 * y2;

    if (x2 + y2 > 4.0) {
      break;
    }

    float temp = x2 * y2 + x * y * (x4 + y4);
    x = x2 - y2 + temp;
    y = x * y + y2 * temp;
    p = vec2(x, y);
    iter = i;
  }

  float col = 0.0;
  if (iter < maxIter) {
    col = float(iter) / maxIter;
  }

  fragColor = vec4(vec3(col), 1.0);
}