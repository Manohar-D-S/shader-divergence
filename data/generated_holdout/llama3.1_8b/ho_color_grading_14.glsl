void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent gradient value
    float t = iTime * 0.1;
    float gradient = smoothstep(0.0, 1.0, sin(t + uv.x * 10.0 + uv.y * 20.0));

    // Filmic tonemapping (from "Filmic Tone Mapping" by Reinhard et al.)
    float exposure = 1.0;
    float white = 1.0;
    float black = 0.0;
    float toneMapped = pow(gradient, 1.0 / exposure) * white + black;

    // Apply a slight gamma correction to make the image more pleasing
    toneMapped = pow(toneMapped, 2.2);

    // Output the final color
    fragColor = vec4(toneMapped, toneMapped, toneMapped, 1.0);
}