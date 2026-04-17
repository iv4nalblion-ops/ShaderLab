Shader "Unlit/OutlineMaterial"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _OutineColor("Outline Color", Color) = (0,0,0,1)
        _OutlineWidth ("Outline Width",Range(0,0.1)) =0.01
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass
        {

            Name "OUTLINE"
            cull Front

            CGPROGRAM
            #pragma vertex vert_outline
            #pragma fragment frag_outline
            #include "UnityCG.cginc"

            struct appdata_outline
            {
                float4 vertex : POSITION;
                float3 normal: NORMAL;
            };

            struct v2f_outline
            {
                float4 vertex : SV_POSITION;
            };

            float _OutlineWidth;
            float4 _OutineColor;

            v2f_outline vert_outline(appdata_outline v)
            {
                v2f_outline o;
                
                float4 expandedPos = v.vertex;
                expandedPos.xyz += v.normal * _OutlineWidth;
                o.vertex = UnityObjectToClipPos (expandedPos);
                

                return o;


            }

            fixed4 frag_outline (v2f_outline i) : SV_Target
            {
                
                return _OutineColor;
            }
            ENDCG
        }

         Pass
        {
           Name "OBJECT"
            Cull Back  // Dibuja las caras frontales normales
            
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            
            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };
            
            struct v2f
            {
                float4 vertex : SV_POSITION;
                float2 uv : TEXCOORD0;
                UNITY_FOG_COORDS(1)
            };
            
            sampler2D _MainTex;
            float4 _MainTex_ST;
            
            v2f vert(appdata v)
            {
                v2f o;
                // Aquí usas TU código original sin modificaciones
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = TRANSFORM_TEX(v.uv, _MainTex);
                UNITY_TRANSFER_FOG(o, o.vertex);
                return o;
            }
            
            fixed4 frag(v2f i) : SV_Target
            {
                fixed4 col = tex2D(_MainTex, i.uv);
                UNITY_APPLY_FOG(i.fogCoord, col);
                return col;
            }
            ENDCG
        }
    }
}
