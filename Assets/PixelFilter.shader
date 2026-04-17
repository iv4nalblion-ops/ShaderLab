Shader "Unlit/PixelFilter"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _PixelSize ("Pixel Size", Int) = 8
        _colorLimit("color limit",range(0,50))=15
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
            float4 _MainTex_ST;
            float _PixelSize;
            float _colorLimit;

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = TRANSFORM_TEX(v.uv, _MainTex);
                UNITY_TRANSFER_FOG(o,o.vertex);
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {   

                
                float2 pixelatedUV = floor(i.uv/_PixelSize)*_PixelSize+_PixelSize*0.5;
                fixed4 col = tex2D(_MainTex,pixelatedUV);

                col.rgb = round(col.rgb*_colorLimit)/_colorLimit;




                // Calculate pixelated UV coordinates
                //float2 pixelatedUV = i.uv;
               // float2 pixelSize = float2(_PixelSize, _PixelSize) * _MainTex_ST.xy;
                
               // pixelatedUV = floor(pixelatedUV / pixelSize) * pixelSize;
               // pixelatedUV += pixelSize * 0.5; // Sample from center of pixel
                
                //fixed4 col = tex2D(_MainTex, pixelatedUV);
                return col;
   
            }
            ENDCG
        }
    }
}
