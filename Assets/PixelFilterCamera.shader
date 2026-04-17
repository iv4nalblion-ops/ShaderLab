Shader "Unlit/PixelFilterCamera"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _PixelSize ("Pixel Size", Int) = 8
        _BorderStrength ("Border Strength", Range(0, 1)) = 0.3
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            // make fog work
            #pragma multi_compile_fog

            #include "UnityCG.cginc"

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float2 uv : TEXCOORD0;
                UNITY_FOG_COORDS(1)
                float4 vertex : SV_POSITION;
            };

            sampler2D _MainTex;
            sampler2D _CamerDepthTexture;
            float4 _MainTex_TexelSize;
            int _PixelSize;
            float _BorderStrength;

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = v.uv;
                UNITY_TRANSFER_FOG(o,o.vertex);
                return o;
            }

            float GetEdge(float2 uv)
            {
                float2 offset = _MainTex_TexelSize.xy;
                
                // Sample neighboring pixels
                float3 center = tex2D(_MainTex, uv).rgb;
                float3 right = tex2D(_MainTex, uv + float2(offset.x, 0)).rgb;
                float3 up = tex2D(_MainTex, uv + float2(0, offset.y)).rgb;
                
                // Calculate color differences
                float edgeH = length(right - center);
                float edgeV = length(up - center);
                
                return max(edgeH, edgeV);
            }


            fixed4 frag (v2f i) : SV_Target
            {
                float2 pixelSize = float2(_PixelSize,_PixelSize)*_MainTex_TexelSize.xy;
                float2 pixelatedUV = floor(i.uv/pixelSize)*pixelSize+pixelSize*0.5;
                float edge = GetEdge(i.uv);
                edge= smoothstep(0.1,0.3,edge)*_BorderStrength;

                fixed4 originalCol =tex2D(_MainTex,i.uv);
                fixed4 pixelatedCol=tex2D(_MainTex,pixelatedUV);

                fixed4 finalCol = lerp(originalCol,pixelatedCol,edge);

                finalCol.rgb *= (1.0 - edge * 0.5);



                UNITY_APPLY_FOG(i.fogCoord, col);
                return finalCol;
            }
            ENDCG
        }
    }
}
