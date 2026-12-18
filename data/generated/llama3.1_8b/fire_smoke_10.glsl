uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;

    // Flame shape
    float flame = smoothstep(0.4, 0.6, uv.y);
    float flameWidth = smoothstep(0.2, 0.4, uv.x);

    // Flame color
    vec3 col = vec3(1.0, 0.5, 0.0); // initial color
    col *= (1.0 - flame); // darken the center of the flame

    // Add some noise to the flame
    col += 0.1 * sin((uv.x + iTime) * 10.0) * sin((uv.y + iTime) * 10.0);

    // Add some gradient to the flame
    col += 0.2 * (uv.y + 0.5) * (1.0 - smoothstep(0.0, 0.2, uv.x));

    // Add some flicker to the flame
    col += 0.05 * sin(iTime * 10.0) * (1.0 - smoothstep(0.0, 0.2, uv.x));

    // Output the final color
    fragColor = vec4(col, 1.0);
}