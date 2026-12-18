void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    float time = iTime * 0.1;

    float radius = length(uv);
    float angle = atan(uv.y, uv.x);

    float polygonSize = 0.05 + sin(time) * 0.05;
    float polygonCount = 10.0 + sin(time) * 5.0;

    float sum = 0.0;
    for (int i = 0; i < int(polygonCount); i++) {
        float sideLength = polygonSize * (i + 1);
        float sideAngle = angle + i * 2 * 3.14159 / polygonCount;
        float sideRadius = radius + sideLength * sin(sideAngle + time);

        sum += step(sideRadius, radius);
    }

    fragColor = vec4(sum, sum, sum, 1.0);
}