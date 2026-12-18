void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Calculate the flicker frequency and phase
    float flicker = sin(iTime*10.0 + uv.x*100.0);

    // Calculate the fire color
    col = vec3(
        1.0 + flicker*0.2, // Red
        0.8 + flicker*0.1, // Orange
        0.5 + flicker*0.2 // Yellow
    );

    // Add some noise to the fire color
    col += vec3(
        sin(iTime*5.0 + uv.y*10.0)*0.1,
        sin(iTime*3.0 + uv.y*20.0)*0.1,
        sin(iTime*7.0 + uv.y*30.0)*0.1
    );

    // Add some ambient light
    col += vec3(0.1, 0.1, 0.1);

    // Output the final color
    fragColor = vec4(col, 1.0);
}