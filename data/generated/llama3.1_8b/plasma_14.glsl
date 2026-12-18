void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float t = iTime * 0.1; // animation speed
    vec2 res = iResolution.xy;

    // Swirl parameters
    float swirlSpeed = 10.0;
    float swirlStrength = 0.5;

    // Calculate swirl coordinates
    vec2 swirlUV = uv + (sin((uv.x + t) * swirlSpeed) + 1.0) * swirlStrength;

    // Plasma parameters
    float plasmaSpeed = 5.0;
    float plasmaStrength = 0.2;

    // Calculate plasma coordinates
    vec2 plasmaUV = swirlUV + (sin((swirlUV.x + t) * plasmaSpeed) + 1.0) * plasmaStrength;

    // Color calculation
    vec3 color = vec3(
        sin(plasmaUV.x * 10.0 + t * 2.0),
        sin(plasmaUV.y * 10.0 + t * 3.0),
        sin((plasmaUV.x + plasmaUV.y) * 10.0 + t * 4.0)
    );

    // Output color
    fragColor = vec4(color, 1.0);
}