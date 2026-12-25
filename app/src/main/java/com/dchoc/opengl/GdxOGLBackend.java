package com.dchoc.opengl;

import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.graphics.Color;
import com.badlogic.gdx.graphics.GL20;
import com.badlogic.gdx.graphics.OrthographicCamera;
import com.badlogic.gdx.graphics.Pixmap;
import com.badlogic.gdx.graphics.Texture;
import com.badlogic.gdx.graphics.g2d.SpriteBatch;

/**
 * libGDX OpenGL ES 2.0/3.0 rendering backend for OGL.java.
 * Replaces legacy GL11 fixed-function drawing with SpriteBatch (y-down top-left origin).
 */
public final class GdxOGLBackend {
    private static SpriteBatch sBatch;
    private static OrthographicCamera sCamera;
    private static Texture sWhitePixel;
    private static boolean sActive = false;
    private static boolean sBatchOpen = false;
    private static int sTexDrawCount = 0;
    private static int sRectDrawCount = 0;

    private GdxOGLBackend() {
    }

    public static void init() {
        if (sActive) {
            return;
        }
        sBatch = new SpriteBatch();
        sCamera = new OrthographicCamera();
        sCamera.setToOrtho(true, Gdx.graphics.getWidth(), Gdx.graphics.getHeight());
        Pixmap pm = new Pixmap(1, 1, Pixmap.Format.RGBA8888);
        pm.setColor(Color.WHITE);
        pm.fill();
        sWhitePixel = new Texture(pm);
        pm.dispose();
        sActive = true;
    }

    public static boolean isActive() {
        return sActive;
    }

    public static void resize(int width, int height) {
        if (sCamera != null) {
            sCamera.setToOrtho(true, width, height);
            sCamera.update();
        }
    }

    public static void beginFrame() {
        if (!sActive) {
            return;
        }
        sTexDrawCount = 0;
        sRectDrawCount = 0;
        sCamera.update();
        sBatch.setProjectionMatrix(sCamera.combined);
        sBatch.begin();
        sBatchOpen = true;
    }

    public static int getTexDrawCount() {
        return sTexDrawCount;
    }

    public static int getRectDrawCount() {
        return sRectDrawCount;
    }

    public static void endFrame() {
        if (!sActive || !sBatchOpen) {
            return;
        }
        sBatch.end();
        sBatchOpen = false;
        Gdx.gl.glDisable(GL20.GL_SCISSOR_TEST);
    }

    public static void dispose() {
        sActive = false;
        sBatchOpen = false;
        if (sWhitePixel != null) {
            sWhitePixel.dispose();
            sWhitePixel = null;
        }
        if (sBatch != null) {
            sBatch.dispose();
            sBatch = null;
        }
        sCamera = null;
    }

    public static void setClip(int x, int y, int width, int height) {
        if (!sActive) {
            return;
        }
        if (sBatchOpen) {
            sBatch.flush();
        }
        int screenH = Gdx.graphics.getHeight();
        Gdx.gl.glEnable(GL20.GL_SCISSOR_TEST);
        Gdx.gl.glScissor(x, screenH - y - height, Math.max(0, width), Math.max(0, height));
    }

    private static float getAlpha(OGLParameters params) {
        if (params == null) {
            return 1.0f;
        }
        return ((params.getColorModification() >>> 24) & 255) / 255.0f;
    }

    public static void drawTexture(OGLRegion region, float x, float y, int transform, int anchor, OGLParameters params, float screenScaleX, float screenScaleY) {
        if (!sActive || !sBatchOpen || region == null || region.getTexture() == null) {
            return;
        }
        Texture tex = region.getTexture().getGdxTexture();
        if (tex == null) {
            return;
        }

        int srcX = region.getRegionX();
        int srcY = region.getRegionY();
        int srcW = region.getRegionWidth();
        int srcH = region.getRegionHeight();

        float scaleX = params != null ? params.getScaleX() : 1.0f;
        float scaleY = params != null ? params.getScaleY() : 1.0f;
        float pivotX = params != null ? params.getPivotX() : 0.0f;
        float pivotY = params != null ? params.getPivotY() : 0.0f;
        float angleDeg = params != null ? params.getAngle() * 0.005493164f : 0.0f;
        float alpha = getAlpha(params);

        float drawW = srcW * scaleX * screenScaleX;
        float drawH = srcH * scaleY * screenScaleY;
        float drawX = (x + pivotX) * screenScaleX;
        float drawY = (y + pivotY) * screenScaleY;

        if ((anchor & OGL.HCENTER) != 0) {
            drawX -= drawW * 0.5f;
        } else if ((anchor & OGL.RIGHT) != 0) {
            drawX -= drawW;
        }
        if ((anchor & OGL.VCENTER) != 0) {
            drawY -= drawH * 0.5f;
        } else if ((anchor & OGL.BOTTOM) != 0) {
            drawY -= drawH;
        }

        boolean flipX = (transform & OGL.TRANS_MIRROR_HORIZONTAL) != 0;
        boolean flipY = (transform & OGL.TRANS_MIRROR_VERTICAL) == 0; // inverted because yDown=true

        if ((transform & OGL.TRANS_ROTATE_90) != 0) {
            angleDeg += 90f;
        } else if ((transform & OGL.TRANS_ROTATE_180) != 0) {
            angleDeg += 180f;
        } else if ((transform & OGL.TRANS_ROTATE_270) != 0) {
            angleDeg += 270f;
        }

        sBatch.setColor(1f, 1f, 1f, alpha);
        sBatch.draw(
                tex,
                drawX, drawY,
                drawW * 0.5f, drawH * 0.5f,
                drawW, drawH,
                1f, 1f,
                angleDeg,
                srcX, srcY, srcW, srcH,
                flipX, flipY
        );
        sBatch.setColor(Color.WHITE);
        sTexDrawCount++;
    }

    public static void fillRect(int x, int y, int width, int height, int argbColor, OGLParameters params, float screenScaleX, float screenScaleY) {
        if (!sActive || !sBatchOpen || sWhitePixel == null) {
            return;
        }
        float scaleX = params != null ? params.getScaleX() : 1.0f;
        float scaleY = params != null ? params.getScaleY() : 1.0f;
        float pivotX = params != null ? params.getPivotX() : 0.0f;
        float pivotY = params != null ? params.getPivotY() : 0.0f;
        float alpha = ((argbColor >>> 24) & 255) / 255f;
        if (params != null) {
            alpha *= getAlpha(params);
        }
        float r = ((argbColor >>> 16) & 255) / 255f;
        float g = ((argbColor >>> 8) & 255) / 255f;
        float b = (argbColor & 255) / 255f;

        sBatch.setColor(r, g, b, alpha);
        sBatch.draw(
                sWhitePixel,
                (x + pivotX) * screenScaleX,
                (y + pivotY) * screenScaleY,
                width * scaleX * screenScaleX,
                height * scaleY * screenScaleY
        );
        sBatch.setColor(Color.WHITE);
        sRectDrawCount++;
    }

    public static void drawRect(int x, int y, int width, int height, int argbColor, OGLParameters params, float screenScaleX, float screenScaleY) {
        fillRect(x, y, width, 1, argbColor, params, screenScaleX, screenScaleY);
        fillRect(x, y + height - 1, width, 1, argbColor, params, screenScaleX, screenScaleY);
        fillRect(x, y, 1, height, argbColor, params, screenScaleX, screenScaleY);
        fillRect(x + width - 1, y, 1, height, argbColor, params, screenScaleX, screenScaleY);
    }

    public static void drawLine(int x1, int y1, int x2, int y2, int argbColor, OGLParameters params, float screenScaleX, float screenScaleY) {
        if (!sActive || !sBatchOpen || sWhitePixel == null) {
            return;
        }
        float dx = (x2 - x1) * screenScaleX;
        float dy = (y2 - y1) * screenScaleY;
        float len = (float) Math.hypot(dx, dy);
        if (len <= 0f) {
            return;
        }
        float angle = (float) Math.toDegrees(Math.atan2(dy, dx));
        float alpha = ((argbColor >>> 24) & 255) / 255f;
        if (params != null) {
            alpha *= getAlpha(params);
        }
        float r = ((argbColor >>> 16) & 255) / 255f;
        float g = ((argbColor >>> 8) & 255) / 255f;
        float b = (argbColor & 255) / 255f;

        sBatch.setColor(r, g, b, alpha);
        sBatch.draw(sWhitePixel, x1 * screenScaleX, y1 * screenScaleY, 0f, 0.5f, len, 1.5f, 1f, 1f, angle, 0, 0, 1, 1, false, false);
        sBatch.setColor(Color.WHITE);
    }
}
