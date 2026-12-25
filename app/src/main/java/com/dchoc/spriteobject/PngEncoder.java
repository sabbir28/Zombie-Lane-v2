package com.dchoc.spriteobject;

import android.graphics.Bitmap;
import java.io.ByteArrayOutputStream;

/**
 * Utility class for encoding pixel/palette data into PNG byte arrays using Android Bitmap.
 */
final class PngEncoder {
    private PngEncoder() {
    }

    static byte[] createPng(int[] palette, byte[] data, int width, int height, int mode, int transparent, int transform, int scale) {
        boolean flipX = (transform & 1) != 0;
        boolean flipY = (transform & 2) != 0;
        boolean hasTransparentIndex = mode == -1 && transparent != 0;

        int outWidth = Math.max(1, (width * scale) >> 10);
        int outHeight = Math.max(1, (height * scale) >> 10);
        int bytesPerPixel = (mode == -1) ? 1 : (mode == 254 ? 3 : 4);

        int[] argb = new int[outWidth * outHeight];
        for (int y = 0; y < outHeight; y++) {
            int srcY = (y * height) / outHeight;
            if (flipY) {
                srcY = (height - 1) - srcY;
            }
            int rowOffset = srcY * width * bytesPerPixel;
            for (int x = 0; x < outWidth; x++) {
                int srcX = (x * width) / outWidth;
                if (flipX) {
                    srcX = (width - 1) - srcX;
                }
                int idx = rowOffset + (srcX * bytesPerPixel);
                int pixel;
                if (mode == -1) {
                    int colorIndex = data[idx] & 255;
                    int rgb = palette[colorIndex] & 0x00FFFFFF;
                    int alpha = (hasTransparentIndex && colorIndex == 0) ? 0x00000000 : 0xFF000000;
                    pixel = alpha | rgb;
                } else if (mode == 254) {
                    int r = data[idx] & 255;
                    int g = data[idx + 1] & 255;
                    int b = data[idx + 2] & 255;
                    pixel = 0xFF000000 | (r << 16) | (g << 8) | b;
                } else {
                    int r = data[idx] & 255;
                    int g = data[idx + 1] & 255;
                    int b = data[idx + 2] & 255;
                    int a = data[idx + 3] & 255;
                    pixel = (a << 24) | (r << 16) | (g << 8) | b;
                }
                argb[(y * outWidth) + x] = pixel;
            }
        }

        Bitmap bitmap = Bitmap.createBitmap(argb, outWidth, outHeight, Bitmap.Config.ARGB_8888);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        bitmap.compress(Bitmap.CompressFormat.PNG, 100, out);
        bitmap.recycle();
        return out.toByteArray();
    }

    static void freeCRCTable() {
        // No-op: CRC table is no longer needed when encoding via android.graphics.Bitmap.
    }
}
