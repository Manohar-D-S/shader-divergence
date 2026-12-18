void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Blob parameters
    vec2 offset = vec2(0.5, 0.5);
    float radius = 0.4;
    float strength = 0.5;

    // Calculate distance to blob
    float d = length(uv - offset) - radius;

    // Metaball calculation
    float metaball = 0.0;
    metaball += strength * smoothstep(0.0, 0.1, d);

    // Merge blobs
    vec2 offset2 = vec2(0.7, 0.7);
    float d2 = length(uv - offset2) - radius;
    metaball += strength * smoothstep(0.0, 0.1, d2);

    // Color
    vec3 col = vec3(metaball);

    // Output
    fragColor = vec4(col, 1.0);
}