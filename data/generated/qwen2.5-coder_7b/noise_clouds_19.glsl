// Define the mainImage function as required by Shadertoy
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // iResolution and iTime are predefined inputs in Shadertoy
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Time-based domain warping
    float time = iTime * 0.5;
    uv.x += sin(uv.y * 10.0 + time) * 0.05;
    uv.y += cos(uv.x * 10.0 + time) * 0.05;

    // Perlin noise
    float noise = pnoise(uv * 10.0 + time, vec2(10.0));

    // Color mapping
    vec3 color = vec3(noise);
    color = mix(vec3(0.1, 0.1, 0.1), vec3(0.8, 0.8, 0.8), color);
    color = pow(color, vec3(1.0 / 2.2)); // Gamma correction

    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Perlin noise function
float pnoise(vec2 p, vec2 freq) {
    vec2 i = floor(p * freq);
    vec2 f = fract(p * freq);
    vec2 u = f * f * (3.0 - 2.0 * f);
    vec2 v = vec2(1.0 - u.x, 1.0 - u.y);
    vec2 a = vec2(0.0, 0.0);
    vec2 b = vec2(1.0, 0.0);
    vec2 c = vec2(0.0, 1.0);
    vec2 d = vec2(1.0, 1.0);

    float n = dot(i, vec2(137.5385, 207.6528));
    n = fract(n);
    n = fract(n * n);
    n = fract(n * n);

    float x = dot(u, vec2(12.9898, 78.233));
    float y = dot(v, vec2(12.9898, 78.233));

    float r = mix(mix(dot(a, vec2(x, y)), dot(b, vec2(x + 1.0, y)), u.x), mix(dot(c, vec2(x, y + 1.0)), dot(d, vec2(x + 1.0, y + 1.0)), u.x), u.y);

    return r * 2.0 - 1.0;
}