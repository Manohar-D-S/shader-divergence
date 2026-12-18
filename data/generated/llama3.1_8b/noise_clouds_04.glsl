void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for cloud movement
    float time = iTime * 0.1;

    // Fractal noise function ( Simplex noise )
    float noise( in vec2 p )
    {
        p = fract(p + 0.5);
        p = p*p*(3.0-2.0*p);
        return dot(p, vec2(1.0, 7.0, 11.0, 13.0, 17.0));
    }

    // Cloud density function
    float cloudDensity( in vec2 p )
    {
        return noise(p + vec2(0.0, time)) * 0.5 + noise(p + vec2(1.0, time)) * 0.3;
    }

    // Cloud shape function
    float cloudShape( in vec2 p )
    {
        return smoothstep(0.0, 1.0, cloudDensity(p));
    }

    // Cloud color function
    vec3 cloudColor( in vec2 p )
    {
        return vec3(cloudShape(p + vec2(0.0, time)) * 0.5 + cloudShape(p + vec2(1.0, time)) * 0.3);
    }

    // Final color
    vec3 col = vec3(0.0);
    for (int i = 0; i < 10; i++)
    {
        col += cloudColor(uv + vec2(float(i), 0.0));
    }
    col = pow(col, vec3(2.2));

    // Output to screen
    fragColor = vec4(col, 1.0);
}