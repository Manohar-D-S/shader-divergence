// Shadertoy one-pass shader for drifting FBM clouds
// By [Your Name]

// Constants
const float PI = 3.141592653589793;
const float TWO_PI = 2.0 * PI;
const float INV_TWO_PI = 1.0 / TWO_PI;
const float FBM_OCTAVES = 8.0;
const float FBM_PERSISTENCE = 0.5;
const float FBM_LACUNARITY = 2.0;
const float CLOUD_DENSITY = 0.5;
const float CLOUD_SMOOTHNESS = 0.8;
const float CLOUD_SPEED = 0.05;

// FBM function
float fbm(vec2 p) {
    float total = 0.0;
    float persistence = FBM_PERSISTENCE;
    float frequency = 1.0;
    float amplitude = 1.0;
    
    for (int i = 0; i < int(FBM_OCTAVES); i++) {
        total += amplitude * noise(p * frequency);
        frequency *= FBM_LACUNARITY;
        amplitude *= persistence;
    }
    
    return total;
}

// Perlin noise function
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    return mix(mix(mix(dot(i + vec2(0.0, 0.0), vec2(157.896, 55.573)), 
                      dot(i + vec2(1.0, 0.0), vec2(131.223, 377.996)), u.x),
                   mix(dot(i + vec2(0.0, 1.0), vec2(203.896, 78.233)), 
                      dot(i + vec2(1.0, 1.0), vec2(107.155, 113.331)), u.y), u.x),
                mix(mix(dot(i + vec2(0.0, 0.0), vec2(377.996, 157.896)), 
                      dot(i + vec2(1.0, 0.0), vec2(113.331, 131.223)), u.x),
                   mix(dot(i + vec2(0.0, 1.0), vec2(78.233, 203.896)), 
                      dot(i + vec2(1.0, 1.0), vec2(157.896, 107.155)), u.y), u.x), u.y);
}

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip Y-axis
    
    // Drift effect
    uv.x += iTime * CLOUD_SPEED;
    
    // Scale UV coordinates
    uv *= 10.0;
    
    // Calculate FBM value
    float cloud = fbm(uv);
    
    // Apply density and smoothness
    cloud = smoothstep(CLOUD_DENSITY - CLOUD_SMOOTHNESS, CLOUD_DENSITY + CLOUD_SMOOTHNESS, cloud);
    
    // Color the cloud
    vec3 color = vec3(cloud);
    color = mix(vec3(0.8, 0.8, 0.8), vec3(1.0, 1.0, 1.0), cloud);
    
    // Set fragment color
    fragColor = vec4(color, 1.0);
}