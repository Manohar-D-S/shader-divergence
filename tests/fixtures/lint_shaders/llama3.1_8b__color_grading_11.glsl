uniform vec2 iResolution; // resolution of the current screen, in pixels
uniform float iTime; // shader playback time in seconds

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  // normalize the fragment coordinate to the range [0, 1]
  vec2 uv = fragCoord / iResolution.xy;

  // create a color gradient based on the fragment position
  vec3 col = mix(vec3(0.5, 0.2, 0.1), vec3(0.2, 0.5, 0.8), uv.x);
  col = mix(col, vec3(0.8, 0.2, 0.5), uv.y);

  // add some animation to the color
  col = mix(col, vec3(0.1, 0.8, 0.2), sin(iTime * 10.0));

  // create a bloom-like effect by adding a blurred version of the color
  vec3 bloom = vec3(0.0);
  float blur = 0.05;
  for (int i = -5; i <= 5; i++) {
    float offset = float(i) * blur;
    bloom += col * exp(-offset * offset);
  }
  bloom /= 11.0;

  // combine the color and bloom
  col += bloom;

  // output the final color
  fragColor = vec4(col, 1.0);
}