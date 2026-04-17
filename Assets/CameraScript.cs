using System.Collections;
using System.Collections.Generic;
using UnityEngine;

    public class CameraScript:MonoBehaviour {
    

    public Shader PixelFilter;
    public float pixelSize = 8;
    public float colorLimit = 0.3f;
    private Material _material;

    void OnRenderImage(RenderTexture source, RenderTexture destination)
    {
        if (PixelFilter == null)
        {
            Graphics.Blit(source, destination);
            return;
        }

        // Create material if needed
        if (_material == null)
        {
            _material = new Material(PixelFilter);
            _material.hideFlags = HideFlags.HideAndDontSave;
        }

        // Set shader properties
        _material.SetFloat("_PixelSize", pixelSize);
        _material.SetFloat("_colorLimit", colorLimit);
        Graphics.Blit(source, destination, _material);

        // Apply the effect
        Graphics.Blit(source, destination, _material);
    }

    void OnDisable()
    {
        if (_material != null) {
            Object.DestroyImmediate(_material);
         }
    }
    }