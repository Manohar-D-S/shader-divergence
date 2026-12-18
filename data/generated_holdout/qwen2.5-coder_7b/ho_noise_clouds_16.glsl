// Drifting FBM Clouds Shader
// by Qwen

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip Y-axis

    float time = iTime * 0.5; // Adjust speed

    // FBM (Fractal Brownian Motion) for clouds
    float fbm(vec2 p) {
        float sum = 0.0;
        float amp = 1.0;
        float freq = 1.0;
        for (int i = 0; i < 8; i++) {
            sum += amp * noise(freq * p + time);
            freq *= 2.0;
            amp *= 0.5;
        }
        return sum;
    }

    // Perlin noise function
    float noise(vec2 p) {
        vec2 i = floor(p);
        vec2 f = fract(p);
        vec2 u = f * f * (3.0 - 2.0 * f);
        return mix(mix(mix(dot(i + vec2(0, 0), vec2(89.83, 27.18)), dot(i + vec2(1, 0), vec2(27.18, 89.83)), u.x), dot(i + vec2(0, 1), vec2(89.83, 27.18)), dot(i + vec2(1, 1), vec2(27.18, 89.83)), u.y), u.x);
    }

    // Drifting effect
    uv.x += time * 0.1;

    // Cloud color
    float cloud = fbm(uv * 10.0);
    vec3 color = vec3(cloud * 0.5, cloud * 0.7, cloud * 0.9);

    // Fog effect
    float fog = smoothstep(0.8, 1.0, uv.y);
    color = mix(color, vec3(0.1, 0.1, 0.1), fog);

    // Output color
    fragColor = vec4(color, 1.0);
}