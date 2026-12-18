void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime * 0.1; // adjust this value to control the speed of the clouds
    vec2 res = iResolution.xy;

    // Cloud parameters
    float lacunarity = 2.0;
    float gain = 0.5;
    float octaves = 6.0;

    // FBM function
    float fbm(vec2 p) {
        float f = 0.0;
        float a = 0.0;
        for (int i = 0; i < int(octaves); i++) {
            f += a * sin(p.x + time + i * 0.1);
            a *= lacunarity;
            p *= 2.0;
        }
        return f;
    }

    // Cloud generation
    vec2 cloudPos = vec2(uv.x + sin(time + uv.y * 10.0) * 0.1, uv.y + cos(time + uv.x * 10.0) * 0.1);
    float cloud = fbm(cloudPos);

    // Color calculation
    vec3 col = vec3(0.0);
    col += 0.5 + 0.5 * sin(cloud + time * 0.1);
    col += 0.2 * sin(cloud + time * 0.2);
    col += 0.1 * sin(cloud + time * 0.3);

    // Output
    fragColor = vec4(col, 1.0);
}