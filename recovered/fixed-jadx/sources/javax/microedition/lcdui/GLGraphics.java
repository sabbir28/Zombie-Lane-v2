package javax.microedition.lcdui;

import com.dchoc.toolkit.CsvIDs;
import java.nio.FloatBuffer;
import java.nio.IntBuffer;
import javax.microedition.khronos.opengles.GL10;
import javax.microedition.khronos.opengles.GL11;
import javax.microedition.khronos.opengles.GL11Ext;
import javax.microedition.midlet.MIDlet;

/* JADX INFO: loaded from: classes.dex */
public class GLGraphics extends Graphics {
    public static final int RENDER_MODE_QUAD = 0;
    public static final int RENDER_MODE_TEXTURE_EXT = 1;
    public static final int RENDER_MODE_VBO = 2;
    private static GLGraphics instance;
    public static int renderMode = 0;
    float blue;
    int clipX;
    int clipY;
    private GL11 gl;
    float green;
    private int mTextureBufferIndex;
    private int mVertexBufferIndex;
    float red;
    private boolean renderModeDecided;
    private final String STRING_DRAW_TEXTURE_EXT = "GL_OES_draw_texture";
    private final String STRING_VBO_EXTENSION = "GL_ARB_vertex_buffer_object";
    int clipW = MIDlet.getWidth();
    int clipH = MIDlet.getHeight();

    protected GLGraphics() {
    }

    private void begin() {
        this.gl.glMatrixMode(5889);
        this.gl.glLoadIdentity();
        this.gl.glOrthof(0.0f, MIDlet.getWidth(), 0.0f, MIDlet.getHeight(), -1.0f, 1.0f);
        this.gl.glMatrixMode(5888);
        this.gl.glLoadIdentity();
        this.gl.glRotatef(180.0f, 0.0f, 0.0f, 1.0f);
        this.gl.glTranslatef(0.0f, -MIDlet.getHeight(), 0.0f);
        this.gl.glRotatef(180.0f, 0.0f, 1.0f, 0.0f);
        this.gl.glPushMatrix();
    }

    private void createVBOBuffer(GL10 gl10) {
        if (this.mVertexBufferIndex == 0 && (gl10 instanceof GL11)) {
            GL11 gl11 = (GL11) gl10;
            int[] iArr = new int[1];
            gl11.glGenBuffers(1, iArr, 0);
            this.mVertexBufferIndex = iArr[0];
            gl11.glGenBuffers(1, iArr, 0);
            this.mTextureBufferIndex = iArr[0];
        }
    }

    private void end() {
        this.gl.glPopMatrix();
    }

    protected static GLGraphics getInstance() {
        if (instance == null) {
            instance = new GLGraphics();
        }
        return instance;
    }

    private int getNextpowerOf2(int i) {
        int i2 = 1;
        while (i2 < i) {
            i2 <<= 1;
        }
        return i2;
    }

    private void init() {
        this.gl.glViewport(0, 0, MIDlet.getWidth(), MIDlet.getHeight());
        this.gl.glBlendFunc(1, 771);
        this.gl.glEnable(3553);
        this.gl.glEnable(CsvIDs.CSVID_MISSIONSETUP76);
        this.gl.glEnableClientState(32884);
        this.gl.glEnableClientState(32888);
        begin();
    }

    private void setUpGLRenderMode() {
        String strGlGetString = this.gl.glGetString(7939);
        if (strGlGetString.indexOf("GL_OES_draw_texture") != -1) {
            renderMode = 1;
        } else if (strGlGetString.indexOf("GL_ARB_vertex_buffer_object") != -1) {
            renderMode = 2;
            createVBOBuffer(this.gl);
        }
    }

    @Override // javax.microedition.lcdui.Graphics
    public void clipRect(int i, int i2, int i3, int i4) {
        int i5 = this.clipX;
        int i6 = this.clipY;
        if (i > this.clipX) {
            i5 = i;
        }
        if (i2 > this.clipY) {
            i6 = i2;
        }
        setClip(i5, i6, i + i3 < this.clipX + this.clipW ? (i + i3) - i5 : (this.clipX + this.clipW) - i5, i2 + i4 < this.clipY + this.clipH ? (i2 + i4) - i6 : (this.clipY + this.clipH) - i6);
    }

    @Override // javax.microedition.lcdui.Graphics
    public void drawArc(int i, int i2, int i3, int i4, int i5, int i6) {
        int i7 = i + (i3 / 2);
        int i8 = i2 + (i4 / 2);
        int i9 = 1;
        if (i6 < 0) {
            i9 = -1;
            i6 = -i6;
        }
        float f = (3.1415927f * i5) / 180.0f;
        float[] fArr = new float[i6 << 2];
        float[] fArr2 = new float[i6 << 3];
        int i10 = 0;
        int i11 = 0;
        for (int i12 = 0; i12 <= i6; i12++) {
            float fCos = i7 + ((((float) Math.cos(f)) * i3) / 2.0f);
            float fSin = i8 - (((i9 * ((float) Math.sin(f))) * i4) / 2.0f);
            fArr[i10] = fCos;
            int i13 = i10 + 1;
            fArr[i13] = fSin;
            i10 = i13 + 1;
            fArr2[i11] = this.red;
            int i14 = i11 + 1;
            fArr2[i14] = this.green;
            int i15 = i14 + 1;
            fArr2[i15] = this.blue;
            int i16 = i15 + 1;
            fArr2[i16] = 1.0f;
            i11 = i16 + 1;
            f += 0.017453292f;
        }
        this.gl.glDisable(CsvIDs.CSVID_MISSIONSETUP76);
        this.gl.glDisable(3553);
        this.gl.glDisableClientState(32888);
        this.gl.glEnableClientState(32886);
        this.gl.glVertexPointer(2, 5126, 0, FloatBuffer.wrap(fArr));
        this.gl.glColorPointer(4, 5126, 0, FloatBuffer.wrap(fArr2));
        this.gl.glDrawArrays(3, 0, i10 >> 1);
        this.gl.glDisableClientState(32886);
        this.gl.glEnable(CsvIDs.CSVID_MISSIONSETUP76);
        this.gl.glEnable(3553);
        this.gl.glEnableClientState(32888);
    }

    @Override // javax.microedition.lcdui.Graphics
    public void drawChars(char[] cArr, int i, int i2, int i3, int i4, int i5) {
    }

    @Override // javax.microedition.lcdui.Graphics
    public void drawImage(Image image, int i, int i2, int i3) {
        int hAdjustForImage = getHAdjustForImage(i3, image.getWidth()) + i;
        int vAdjustForImage = i2 + getVAdjustForImage(i3, image.getHeight());
        float fMax = Math.max(this.clipX, hAdjustForImage);
        float fMin = Math.min(this.clipX + this.clipW, image.getWidth() + hAdjustForImage);
        float fMax2 = Math.max(this.clipY, vAdjustForImage);
        float fMin2 = Math.min(this.clipY + this.clipH, image.getHeight() + vAdjustForImage);
        if (fMin <= fMax || fMin2 <= fMax2) {
            return;
        }
        switch (renderMode) {
            case 0:
                int texWidth = image.getTexWidth();
                int texHeight = image.getTexHeight();
                this.gl.glBindTexture(3553, image.getTexture());
                this.gl.glVertexPointer(2, 5126, 0, FloatBuffer.wrap(new float[]{fMax, fMax2, fMax, fMin2, fMin, fMax2, fMin, fMin2}));
                this.gl.glTexCoordPointer(2, 5126, 0, FloatBuffer.wrap(new float[]{(fMax - hAdjustForImage) / texWidth, (fMax2 - vAdjustForImage) / texHeight, (fMax - hAdjustForImage) / texWidth, (fMin2 - vAdjustForImage) / texHeight, (fMin - hAdjustForImage) / texWidth, (fMax2 - vAdjustForImage) / texHeight, (fMin - hAdjustForImage) / texWidth, (fMin2 - vAdjustForImage) / texHeight}));
                this.gl.glDrawArrays(5, 0, 4);
                break;
            case 1:
                this.gl.glBindTexture(3553, image.getTexture());
                ((GL11Ext) this.gl).glDrawTexfOES(fMax, (MIDlet.getHeight() - fMax2) - image.getHeight(), 0.0f, image.getWidth(), image.getHeight());
                break;
            case 2:
                GL11 gl11 = this.gl;
                float[] fArr = {fMax, fMax2, fMax, fMin2, fMin, fMax2, fMin, fMin2};
                int texWidth2 = image.getTexWidth();
                int texHeight2 = image.getTexHeight();
                float[] fArr2 = {(fMax - hAdjustForImage) / texWidth2, (fMax2 - vAdjustForImage) / texHeight2, (fMax - hAdjustForImage) / texWidth2, (fMin2 - vAdjustForImage) / texHeight2, (fMin - hAdjustForImage) / texWidth2, (fMax2 - vAdjustForImage) / texHeight2, (fMin - hAdjustForImage) / texWidth2, (fMin2 - vAdjustForImage) / texHeight2};
                if (this.mVertexBufferIndex != 0) {
                    FloatBuffer floatBufferWrap = FloatBuffer.wrap(fArr);
                    gl11.glBindBuffer(34962, this.mVertexBufferIndex);
                    gl11.glBufferData(34962, floatBufferWrap.capacity() * 32, floatBufferWrap, 35044);
                    gl11.glVertexPointer(2, 5126, 0, 0);
                }
                if (this.mTextureBufferIndex != 0) {
                    FloatBuffer floatBufferWrap2 = FloatBuffer.wrap(fArr2);
                    gl11.glBindBuffer(34962, this.mTextureBufferIndex);
                    gl11.glBufferData(34962, floatBufferWrap2.capacity() * 32, floatBufferWrap2, 35044);
                    gl11.glBindTexture(3553, image.getTexture());
                    gl11.glTexCoordPointer(2, 5126, 0, 0);
                }
                gl11.glDrawArrays(5, 0, 4);
                gl11.glBufferData(34962, 0, null, 35044);
                gl11.glBindBuffer(34962, 0);
                break;
        }
    }

    @Override // javax.microedition.lcdui.Graphics
    public void drawLine(int i, int i2, int i3, int i4) {
        this.gl.glDisableClientState(32888);
        this.gl.glDisable(3553);
        this.gl.glDisable(CsvIDs.CSVID_MISSIONSETUP76);
        FloatBuffer floatBufferAllocate = FloatBuffer.allocate(4);
        floatBufferAllocate.put(new float[]{i, i2, i3, i4});
        float[] fArr = {this.red, this.green, this.blue, 0.0f, this.red, this.green, this.blue, 0.0f};
        FloatBuffer floatBufferAllocate2 = FloatBuffer.allocate(8);
        floatBufferAllocate2.put(fArr);
        this.gl.glEnableClientState(32886);
        this.gl.glVertexPointer(2, 5126, 0, floatBufferAllocate);
        this.gl.glColorPointer(4, 5126, 0, floatBufferAllocate2);
        this.gl.glDrawArrays(1, 0, 2);
        this.gl.glDisableClientState(32886);
        this.gl.glEnableClientState(32888);
        this.gl.glEnable(3553);
        this.gl.glEnable(CsvIDs.CSVID_MISSIONSETUP76);
    }

    @Override // javax.microedition.lcdui.Graphics
    public void drawRGB(int[] iArr, int i, int i2, int i3, int i4, int i5, int i6, boolean z) {
        int[] iArr2 = new int[1];
        this.gl.glGenTextures(1, iArr2, 0);
        this.gl.glBindTexture(3553, iArr2[0]);
        int nextpowerOf2 = getNextpowerOf2(i5);
        int nextpowerOf3 = getNextpowerOf2(i6);
        int[] iArr3 = new int[nextpowerOf2 * nextpowerOf3 * 4];
        int i7 = 0;
        while (true) {
            int i8 = i7;
            if (i8 >= i6) {
                this.gl.glTexImage2D(3553, 0, 6408, nextpowerOf2, nextpowerOf3, 0, 6408, 5121, IntBuffer.wrap(iArr3));
                this.gl.glTexParameterx(3553, 10241, 9728);
                int i9 = i3 + i5;
                int i10 = i4 + i6;
                this.gl.glVertexPointer(2, 5126, 0, FloatBuffer.wrap(new float[]{i3, i4, i3, i10, i9, i4, i9, i10}));
                this.gl.glTexCoordPointer(2, 5126, 0, FloatBuffer.wrap(new float[]{0.0f, 0.0f, 0.0f, (1.0f * i6) / nextpowerOf3, (1.0f * i5) / nextpowerOf2, 0.0f, (1.0f * i5) / nextpowerOf2, (1.0f * i6) / nextpowerOf3}));
                this.gl.glDrawArrays(5, 0, 4);
                this.gl.glDisableClientState(32884);
                this.gl.glDeleteTextures(1, iArr2, 0);
                return;
            }
            for (int i11 = 0; i11 < i5; i11++) {
                int i12 = iArr[(i8 * i5) + i11];
                int i13 = ((i8 * nextpowerOf2) + i11) << 2;
                int i14 = i13 + 1;
                iArr3[i13] = (i12 >> 16) & 255;
                int i15 = i14 + 1;
                iArr3[i14] = (i12 >> 8) & 255;
                int i16 = i15 + 1;
                iArr3[i15] = (i12 >> 0) & 255;
                if (z) {
                    iArr3[i16] = (i12 >> 24) & 255;
                } else {
                    iArr3[i16] = 255;
                }
            }
            i7 = i8 + 1;
        }
    }

    @Override // javax.microedition.lcdui.Graphics
    public void drawRect(int i, int i2, int i3, int i4) {
        this.gl.glDisable(CsvIDs.CSVID_MISSIONSETUP76);
        this.gl.glDisable(3553);
        this.gl.glDisableClientState(32888);
        float[] fArr = {this.red, this.green, this.blue, 0.0f, this.red, this.green, this.blue, 0.0f, this.red, this.green, this.blue, 0.0f, this.red, this.green, this.blue, 0.0f};
        this.gl.glEnableClientState(32886);
        this.gl.glVertexPointer(2, 5126, 0, FloatBuffer.wrap(new float[]{i, i2, i, i2 + i4, i + i3, i2 + i4, i + i3, i2}));
        this.gl.glColorPointer(4, 5126, 0, FloatBuffer.wrap(fArr));
        this.gl.glDrawArrays(2, 0, 4);
        this.gl.glDisableClientState(32886);
        this.gl.glEnable(CsvIDs.CSVID_MISSIONSETUP76);
        this.gl.glEnable(3553);
        this.gl.glEnableClientState(32888);
    }

    @Override // javax.microedition.lcdui.Graphics
    public void drawRegion(Image image, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        int hAdjustForImage = getHAdjustForImage(i8, i3) + i6;
        int vAdjustForImage = getVAdjustForImage(i8, i4) + i7;
        float[] fArr = {0.0f, 0.0f, 0.0f, i4, i3, 0.0f, i3, i4};
        float[] fArr2 = {1.0f * (i / image.getTexWidth()), 1.0f * (i2 / image.getTexHeight()), 1.0f * (i / image.getTexWidth()), 1.0f * ((i2 + i4) / image.getTexHeight()), 1.0f * ((i + i3) / image.getTexWidth()), 1.0f * (i2 / image.getTexHeight()), 1.0f * ((i + i3) / image.getTexWidth()), 1.0f * ((i2 + i4) / image.getTexHeight())};
        this.gl.glPushMatrix();
        this.gl.glTranslatef(hAdjustForImage, vAdjustForImage, 0.0f);
        if (i5 != 0) {
            if (i5 >= 4) {
                this.gl.glTranslatef(i4 * 0.5f, i3 * 0.5f, 0.0f);
            } else {
                this.gl.glTranslatef(i3 * 0.5f, i4 * 0.5f, 0.0f);
            }
            switch (i5) {
                case 1:
                    this.gl.glRotatef(180.0f, 0.0f, 0.0f, 1.0f);
                    this.gl.glScalef(-1.0f, 1.0f, 1.0f);
                    break;
                case 2:
                    this.gl.glScalef(-1.0f, 1.0f, 1.0f);
                    break;
                case 3:
                    this.gl.glRotatef(180.0f, 0.0f, 0.0f, 1.0f);
                    break;
                case 4:
                    this.gl.glRotatef(270.0f, 0.0f, 0.0f, 1.0f);
                    this.gl.glScalef(-1.0f, 1.0f, 1.0f);
                    break;
                case 5:
                    this.gl.glRotatef(90.0f, 0.0f, 0.0f, 1.0f);
                    break;
                case 6:
                    this.gl.glRotatef(270.0f, 0.0f, 0.0f, 1.0f);
                    break;
                case 7:
                    this.gl.glRotatef(90.0f, 0.0f, 0.0f, 1.0f);
                    this.gl.glScalef(-1.0f, 1.0f, 1.0f);
                    break;
            }
            this.gl.glTranslatef((-i3) * 0.5f, (-i4) * 0.5f, 0.0f);
        }
        this.gl.glBindTexture(3553, image.getTexture());
        this.gl.glVertexPointer(2, 5126, 0, FloatBuffer.wrap(fArr));
        this.gl.glTexCoordPointer(2, 5126, 0, FloatBuffer.wrap(fArr2));
        this.gl.glDrawArrays(5, 0, 4);
        this.gl.glPopMatrix();
    }

    @Override // javax.microedition.lcdui.Graphics
    public void drawRoundRect(int i, int i2, int i3, int i4, int i5, int i6) {
        drawArc((i + i3) - i5, i2, i5, i6, 0, 90);
        drawArc(i, i2, i5, i6, 90, 90);
        drawArc(i, (i2 + i4) - i6, i5, i6, 180, 90);
        drawArc((i + i3) - i5, (i2 + i4) - i6, i5, i6, 270, 90);
        drawLine((i5 / 2) + i, i2, (i + i3) - (i5 / 2), i2);
        drawLine(i, (i6 / 2) + i2, i, (i2 + i4) - (i6 / 2));
        drawLine((i5 / 2) + i, i2 + i4, (i + i3) - (i5 / 2), i2 + i4);
        drawLine(i + i3, (i2 + i4) - (i6 / 2), i + i3, (i6 / 2) + i2);
    }

    @Override // javax.microedition.lcdui.Graphics
    public void drawString(String str, int i, int i2, int i3) {
    }

    @Override // javax.microedition.lcdui.Graphics
    public void fillArc(int i, int i2, int i3, int i4, int i5, int i6) {
        int i7 = i + (i3 / 2);
        int i8 = i2 + (i4 / 2);
        int i9 = 1;
        if (i6 < 0) {
            i9 = -1;
            i6 = -i6;
        }
        float f = (3.1415927f * i5) / 180.0f;
        int i10 = i6 + 1;
        float[] fArr = new float[i10 << 2];
        float[] fArr2 = new float[i10 << 3];
        fArr[0] = i7;
        fArr[1] = i8;
        int i11 = 2;
        fArr2[0] = this.red;
        fArr2[1] = this.green;
        fArr2[2] = this.blue;
        fArr2[3] = 1.0f;
        int i12 = 4;
        for (int i13 = 0; i13 <= i6; i13++) {
            float fCos = i7 + ((((float) Math.cos(f)) * i3) / 2.0f);
            float fSin = i8 - (((i9 * ((float) Math.sin(f))) * i4) / 2.0f);
            fArr[i11] = fCos;
            int i14 = i11 + 1;
            fArr[i14] = fSin;
            i11 = i14 + 1;
            fArr2[i12] = this.red;
            int i15 = i12 + 1;
            fArr2[i15] = this.green;
            int i16 = i15 + 1;
            fArr2[i16] = this.blue;
            int i17 = i16 + 1;
            fArr2[i17] = 1.0f;
            i12 = i17 + 1;
            f += 0.017453292f;
        }
        this.gl.glDisable(CsvIDs.CSVID_MISSIONSETUP76);
        this.gl.glDisable(3553);
        this.gl.glDisableClientState(32888);
        this.gl.glEnableClientState(32886);
        this.gl.glVertexPointer(2, 5126, 0, FloatBuffer.wrap(fArr));
        this.gl.glColorPointer(4, 5126, 0, FloatBuffer.wrap(fArr2));
        this.gl.glDrawArrays(6, 0, i11 >> 1);
        this.gl.glDisableClientState(32886);
        this.gl.glEnable(CsvIDs.CSVID_MISSIONSETUP76);
        this.gl.glEnable(3553);
        this.gl.glEnableClientState(32888);
    }

    @Override // javax.microedition.lcdui.Graphics
    public void fillRect(int i, int i2, int i3, int i4) {
        this.gl.glDisable(CsvIDs.CSVID_MISSIONSETUP76);
        this.gl.glDisable(3553);
        this.gl.glDisableClientState(32888);
        float[] fArr = {this.red, this.green, this.blue, 0.0f, this.red, this.green, this.blue, 0.0f, this.red, this.green, this.blue, 0.0f, this.red, this.green, this.blue, 0.0f};
        this.gl.glVertexPointer(2, 5126, 0, FloatBuffer.wrap(new float[]{i, i2, i, i2 + i4, i + i3, i2, i + i3, i2 + i4}));
        this.gl.glColorPointer(4, 5126, 0, FloatBuffer.wrap(fArr));
        this.gl.glEnableClientState(32886);
        this.gl.glDrawArrays(5, 0, 4);
        this.gl.glDisableClientState(32886);
        this.gl.glEnable(CsvIDs.CSVID_MISSIONSETUP76);
        this.gl.glEnable(3553);
        this.gl.glEnableClientState(32888);
    }

    @Override // javax.microedition.lcdui.Graphics
    public void fillRoundRect(int i, int i2, int i3, int i4, int i5, int i6) {
        fillArc((i + i3) - i5, i2, i5, i6, 0, 90);
        fillArc(i, i2, i5, i6, 90, 90);
        fillArc(i, (i2 + i4) - i6, i5, i6, 180, 90);
        fillArc((i + i3) - i5, (i2 + i4) - i6, i5, i6, 270, 90);
        fillRect((i5 / 2) + i, i2, i3 - i5, i4);
        fillRect(i, (i6 / 2) + i2, i5, i4 - i6);
        fillRect((i + i3) - (i5 / 2), (i6 / 2) + i2, i5 / 2, i4 - i6);
    }

    @Override // javax.microedition.lcdui.Graphics
    public void fillTriangle(int i, int i2, int i3, int i4, int i5, int i6) {
        float[] fArr = {this.red, this.green, this.blue, 0.0f, this.red, this.green, this.blue, 0.0f, this.red, this.green, this.blue, 0.0f};
        this.gl.glDisable(CsvIDs.CSVID_MISSIONSETUP76);
        this.gl.glDisable(3553);
        this.gl.glDisableClientState(32888);
        this.gl.glEnableClientState(32886);
        this.gl.glVertexPointer(2, 5126, 0, FloatBuffer.wrap(new float[]{i, i2, i3, i4, i5, i6}));
        this.gl.glColorPointer(4, 5126, 0, FloatBuffer.wrap(fArr));
        this.gl.glDrawArrays(4, 0, 3);
        this.gl.glDisableClientState(32886);
        this.gl.glEnable(CsvIDs.CSVID_MISSIONSETUP76);
        this.gl.glEnable(3553);
        this.gl.glEnableClientState(32888);
    }

    @Override // javax.microedition.lcdui.Graphics
    public int getBlueComponent() {
        return (int) this.blue;
    }

    @Override // javax.microedition.lcdui.Graphics
    public int getClipHeight() {
        return this.clipH;
    }

    @Override // javax.microedition.lcdui.Graphics
    public int getClipWidth() {
        return this.clipW;
    }

    @Override // javax.microedition.lcdui.Graphics
    public int getClipX() {
        return this.clipX;
    }

    @Override // javax.microedition.lcdui.Graphics
    public int getClipY() {
        return this.clipY;
    }

    @Override // javax.microedition.lcdui.Graphics
    public int getColor() {
        return (((int) (this.red * 255.0f)) << 16) | (((int) (this.green * 255.0f)) << 8) | (((int) (this.blue * 255.0f)) << 0);
    }

    public GL11 getGl() {
        return this.gl;
    }

    @Override // javax.microedition.lcdui.Graphics
    public int getGreenComponent() {
        return (int) this.green;
    }

    @Override // javax.microedition.lcdui.Graphics
    public int getRedComponent() {
        return (int) this.red;
    }

    @Override // javax.microedition.lcdui.Graphics
    public void setClip(int i, int i2, int i3, int i4) {
        this.clipX = i;
        this.clipY = i2;
        this.clipW = i3;
        this.clipH = i4;
        this.gl.glScissor(this.clipX, (MIDlet.getHeight() - this.clipY) - this.clipH, this.clipW, this.clipH);
        this.gl.glEnable(CsvIDs.CSVID_OBJECTIVE255);
    }

    @Override // javax.microedition.lcdui.Graphics
    public void setColor(int i) {
        setColor((i >> 16) & 255, (i >> 8) & 255, (i >> 0) & 255);
    }

    @Override // javax.microedition.lcdui.Graphics
    public void setColor(int i, int i2, int i3) {
        this.red = i / 255.0f;
        this.green = i2 / 255.0f;
        this.blue = i3 / 255.0f;
    }

    protected void setGl(GL11 gl11) {
        this.gl = gl11;
        if (!this.renderModeDecided) {
            setUpGLRenderMode();
            this.renderModeDecided = true;
        }
        init();
    }
}
