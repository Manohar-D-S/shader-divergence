// Define the mainImage function as required by Shadertoy
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize the pixel coordinates to the range [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale the UV coordinates to create a more realistic fire effect
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;
    
    // Time-based parameters to control the flickering effect
    float time = iTime * 0.5;
    
    // Perlin noise to simulate the flickering
    float noise = pnoise(vec3(uv * 10.0, time), vec3(10.0));
    noise = smoothstep(0.0, 1.0, noise);
    
    // Scale the noise to create a more dramatic flickering effect
    noise = pow(noise, 2.0);
    
    // Create a radial gradient to simulate the fire's shape
    float dist = length(uv);
    dist = smoothstep(0.0, 0.5, dist);
    
    // Combine the noise and radial gradient to create the fire effect
    float fireIntensity = noise * dist;
    
    // Simple lighting model to simulate the fire's color
    vec3 fireColor = vec3(1.0, 0.5, 0.0);
    fireColor *= fireIntensity;
    
    // Set the fragment color
    fragColor = vec4(fireColor, 1.0);
}

// Perlin noise function
float pnoise(vec3 p, vec3 rep) {
    vec3 i = floor(p);
    vec3 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    
    vec3 u = i + vec3(0.0, 0.0, 0.0);
    vec3 v = i + vec3(1.0, 0.0, 0.0);
    vec3 w = i + vec3(0.0, 1.0, 0.0);
    vec3 x = i + vec3(1.0, 1.0, 0.0);
    vec3 y = i + vec3(0.0, 0.0, 1.0);
    vec3 z = i + vec3(1.0, 0.0, 1.0);
    vec3 a = i + vec3(0.0, 1.0, 1.0);
    vec3 b = i + vec3(1.0, 1.0, 1.0);
    
    u = mod(u, rep);
    v = mod(v, rep);
    w = mod(w, rep);
    x = mod(x, rep);
    y = mod(y, rep);
    z = mod(z, rep);
    a = mod(a, rep);
    b = mod(b, rep);
    
    vec3 g = vec3(1.0, 1.0, 1.0);
    vec3 hash = fract(vec3(dot(u, g), dot(v, g), dot(w, g)));
    vec3 hash2 = fract(vec3(dot(x, g), dot(y, g), dot(z, g)));
    vec3 hash3 = fract(vec3(dot(a, g), dot(b, g), dot(i, g)));
    
    vec3 n0 = hash;
    vec3 n1 = hash2;
    vec3 n2 = hash3;
    
    vec3 n = mix(mix(n0, n1, f.x), mix(n2, hash, f.x), f.y);
    n = mix(n, mix(hash2, hash3, f.x), f.y);
    n = mix(n, mix(hash3, hash, f.x), f.y);
    
    return n;
}