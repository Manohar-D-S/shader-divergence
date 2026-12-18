out vec4 FragColor;

uniform vec2 iResolution;
uniform float iTime;

// Function to rotate a point around the origin by an angle
vec2 rotate(vec2 p, float a) {
    float s = sin(a);
    float c = cos(a);
    return mat2(c, -s, s, c) * p;
}

// Function to scale a point around the origin
vec2 scale(vec2 p, vec2 s) {
    return p * s;
}

// Function to apply an IFS transformation
vec2 ifs(vec2 p) {
    float t = fract(iTime * 0.1);
    vec2 q = p;
    if (t < 0.25) {
        q = rotate(p, radians(90.0));
    } else if (t < 0.5) {
        q = scale(p, vec2(0.5, 0.5));
    } else if (t < 0.75) {
        q = rotate(p, radians(-90.0));
    } else {
        q = scale(p, vec2(0.5, 0.5));
    }
    return q;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec2 p = uv;
    for (int i = 0; i < 100; i++) {
        p = ifs(p);
    }

    float dist = length(p);
    float color = 1.0 - smoothstep(0.01, 0.02, dist);

    fragColor = vec4(vec3(color), 1.0);
}