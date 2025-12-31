uniform sampler2D uTexture;
uniform vec3 uColor;

void main() {
    vec4 texColor = texture2D(uTexture, gl_PointCoord);
    float alpha = texColor.r;
    
    // Boost brightness for glow
    vec3 finalColor = uColor * texColor.r * 2.0;  // multiply brightness

    gl_FragColor = vec4(finalColor, alpha);

    #include <tonemapping_fragment>
    #include <colorspace_fragment>
}