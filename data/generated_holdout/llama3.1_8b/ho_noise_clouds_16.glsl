void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // FBM parameters
    float lacunarity = 2.0;
    float gain = 0.5;
    float octaves = 6.0;

    // FBM function
    float fbm(vec2 p)
    {
        float f = 0.0;
        float a = 0.0;
        for (int i = 0; i < int(octaves); i++) {
            f += sin(a + p.xyx + vec3(0.0, t, t*0.1));
            a += 1.0 / lacunarity;
            p *= lacunarity;
        }
        return f * gain;
    }

    // Clouds
    vec2 cloudPos = vec2(sin(t), cos(t));
    vec2 cloudUV = uv + cloudPos * 0.1;
    float cloud = fbm(cloudUV);

    // Sky
    vec3 col = vec3(0.0);
    if (cloud < 0.5) {
        col = vec3(0.5, 0.5, 0.5);
    } else {
        col = vec3(0.8, 0.8, 0.8);
    }

    // Output
    fragColor = vec4(col, 1.0);
}