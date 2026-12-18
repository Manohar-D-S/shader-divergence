out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Function to calculate the fractal Brownian motion
float fbm(vec2 p) {
    float total = 0.0;
    float frequency = 1.0;
    float amplitude = 1.0;
    float persistence = 0.5;
    float lacunarity = 2.0;
    float gain = 0.5;
    
    for (int i = 0; i < 8; i++) {
        total += amplitude * noise(p * frequency);
        frequency *= lacunarity;
        amplitude *= persistence;
    }
    
    return total;
}

// Function to calculate the noise using Perlin noise
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    
    vec2 u = smoothstep(vec2(0.0), vec2(1.0), f);
    vec2 v = smoothstep(vec2(0.0), vec2(1.0), f - vec2(1.0));
    
    vec2 a = vec2(dot(vec2(127.1, 311.7), i + vec2(0.0, 0.0)));
    vec2 b = vec2(dot(vec2(269.5, 183.3), i + vec2(1.0, 0.0)));
    vec2 c = vec2(dot(vec2(191.6, 106.1), i + vec2(0.0, 1.0)));
    vec2 d = vec2(dot(vec2(437.5, 827.3), i + vec2(1.0, 1.0)));
    
    vec2 u0 = mix(vec2(a, b), vec2(c, d), u.x);
    vec2 v0 = mix(u0, mix(vec2(a + 1.0, b + 1.0), vec2(c + 1.0, d + 1.0), u.x), v.y);
    
    return v0.y;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;
    
    float time = iTime * 0.5;
    float scale = 10.0;
    float cloud = fbm(uv * scale + time);
    
    cloud = smoothstep(0.0, 1.0, cloud);
    cloud = pow(cloud, 2.0);
    
    fragColor = vec4(cloud, cloud, cloud, 1.0);
}