uniform vec2 iResolution; // resolution of the canvas
uniform float iTime; // time in seconds

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // normalize the fragment coordinate
    vec2 uv = fragCoord/iResolution.xy;

    // create some rain drop parameters
    float dropSize = 0.1;
    float dropSpeed = 0.1;
    float dropSpacing = 0.2;

    // create a rain drop at the current time
    float dropX = sin(iTime * dropSpeed) * dropSpacing;
    float dropY = cos(iTime * dropSpeed) * dropSpacing;

    // create a circle to represent the rain drop
    float dist = length(uv - vec2(dropX, dropY));
    float drop = smoothstep(dropSize, dropSize + 0.01, dist);

    // create some water ripple parameters
    float rippleSpeed = 0.05;
    float rippleSpacing = 0.1;

    // create a ripple at the current time
    float rippleX = sin(iTime * rippleSpeed) * rippleSpacing;
    float rippleY = cos(iTime * rippleSpeed) * rippleSpacing;

    // create a circle to represent the ripple
    dist = length(uv - vec2(rippleX, rippleY));
    float ripple = smoothstep(rippleSpacing, rippleSpacing + 0.01, dist);

    // combine the rain drop and ripple
    vec3 col = vec3(0.0);
    col += vec3(0.5, 0.5, 1.0) * drop; // blue for the rain drop
    col += vec3(0.2, 0.2, 0.2) * ripple; // gray for the ripple

    // output the final color
    fragColor = vec4(col, 1.0);
}