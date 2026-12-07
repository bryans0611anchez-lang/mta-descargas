texture ScreenSource;

sampler ScreenSampler = sampler_state
{
    Texture = ScreenSource;
};

float BlurStrength = 0.0025;

float4 PixelShaderFunction(float2 TexCoord : TEXCOORD0) : COLOR0
{
    float4 color = tex2D(ScreenSampler, TexCoord) * 0.36;

    color += tex2D(ScreenSampler, TexCoord + float2( BlurStrength, 0)) * 0.16;
    color += tex2D(ScreenSampler, TexCoord + float2(-BlurStrength, 0)) * 0.16;

    color += tex2D(ScreenSampler, TexCoord + float2(0, BlurStrength)) * 0.16;
    color += tex2D(ScreenSampler, TexCoord + float2(0,-BlurStrength)) * 0.16;

    return color;
}

technique Blur
{
    pass P0
    {
        PixelShader = compile ps_2_0 PixelShaderFunction();
    }
}