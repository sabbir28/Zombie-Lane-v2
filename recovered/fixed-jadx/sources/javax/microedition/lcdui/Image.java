package javax.microedition.lcdui;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import com.dchoc.Constants;
import com.dchoc.toolkit.Toolkit;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public class Image {
    private static final Bitmap.Config BITMAP_ARGB_4444_CONFIG = Bitmap.Config.ARGB_4444;
    private static final Bitmap.Config BITMAP_ARGB_8888_CONFIG = Bitmap.Config.ARGB_8888;
    private static final Bitmap.Config BITMAP_RGB_565_CONFIG = Bitmap.Config.RGB_565;
    private static final int INVALID = -1;
    private Bitmap bmp;
    private boolean mutable;
    private int texHeight;
    private int texWidth;
    private int texture = -1;

    private Image(Bitmap bitmap) {
        this.bmp = bitmap;
    }

    public static Image createImage(int i, int i2) {
        Image image = new Image(Bitmap.createBitmap(i, i2, Constants.SUPPRESS_ALPHA ? Bitmap.Config.RGB_565 : Bitmap.Config.ARGB_8888));
        image.mutable = true;
        return image;
    }

    public static Image createImage(InputStream inputStream) throws IOException {
        if (inputStream == null) {
            throw new NullPointerException();
        }
        return new Image(BitmapFactory.decodeStream(inputStream));
    }

    public static Image createImage(String str) throws IOException {
        InputStream resourceAsStream = Image.class.getResourceAsStream(str);
        if (resourceAsStream == null) {
            File file = new File(str);
            if (file.exists()) {
                resourceAsStream = new FileInputStream(file);
            }
        }
        if (resourceAsStream == null) {
            throw new IOException();
        }
        return createImage(resourceAsStream);
    }

    public static Image createImage(Image image) {
        return new Image(Bitmap.createBitmap(image.bmp));
    }

    public static Image createImage(Image image, int i, int i2, int i3, int i4, int i5) {
        throw new RuntimeException("unsupported method");
    }

    public static Image createImage(byte[] bArr, int i, int i2) {
        return new Image(BitmapFactory.decodeByteArray(bArr, i, i2));
    }

    public static Image createRGBImage(int[] iArr, int i, int i2, boolean z) {
        return new Image(Bitmap.createBitmap(iArr, i, i2, z ? Bitmap.Config.ARGB_8888 : Bitmap.Config.RGB_565));
    }

    public static Image createStretchedImage(InputStream inputStream) throws IOException {
        if (inputStream == null) {
            throw new NullPointerException();
        }
        return new Image(Bitmap.createScaledBitmap(BitmapFactory.decodeStream(inputStream), Toolkit.getScreenWidth(), Toolkit.getScreenHeight(), true));
    }

    public static Image createStretchedImage(String str) throws IOException {
        InputStream resourceAsStream = Image.class.getResourceAsStream(str);
        if (resourceAsStream == null) {
            throw new IOException();
        }
        return createStretchedImage(resourceAsStream);
    }

    public Bitmap getBmp() {
        return this.bmp;
    }

    public Graphics getGraphics() {
        if (isMutable()) {
            return new Graphics(this.bmp);
        }
        throw new IllegalStateException();
    }

    public int getHeight() {
        return this.bmp.getHeight();
    }

    public void getRGB(int[] iArr, int i, int i2, int i3, int i4, int i5, int i6) {
        this.bmp.getPixels(iArr, i, i2, i3, i4, i5, i6);
    }

    public int getTexHeight() {
        return this.texHeight;
    }

    public int getTexWidth() {
        return this.texWidth;
    }

    public int getTexture() {
        return this.texture;
    }

    public int getWidth() {
        return this.bmp.getWidth();
    }

    public boolean isMutable() {
        return this.mutable;
    }

    public void setTexHeight(int i) {
        this.texHeight = i;
    }

    public void setTexWidth(int i) {
        this.texWidth = i;
    }

    public void setTexture(int i) {
        this.texture = i;
    }
}
