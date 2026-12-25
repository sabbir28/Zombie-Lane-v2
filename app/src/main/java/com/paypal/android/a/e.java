package com.paypal.android.a;

import android.R;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.paypal.android.MEP.PayPal;
import java.io.ByteArrayInputStream;

/* JADX INFO: loaded from: classes.dex */
public final class e {
    public static Drawable a(int i, int i2) throws Throwable {
        ByteArrayInputStream byteArrayInputStream;
        Throwable th;
        Drawable drawableCreateFromStream = null;
        try {
            byteArrayInputStream = new ByteArrayInputStream(g.a(i, i2));
            try {
                drawableCreateFromStream = Drawable.createFromStream(byteArrayInputStream, "" + i + "." + i2);
                try {
                    byteArrayInputStream.close();
                } catch (Throwable th2) {
                }
            } catch (Throwable th3) {
                th = th3;
                if (byteArrayInputStream != null) {
                    try {
                        byteArrayInputStream.close();
                    } catch (Throwable th4) {
                    }
                }
                throw th;
            }
        } catch (Throwable th5) {
            byteArrayInputStream = null;
        }
        return drawableCreateFromStream;
    }

    public static StateListDrawable a() {
        StateListDrawable stateListDrawable = new StateListDrawable();
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-6733, -22016});
        GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-211356, -1937101});
        GradientDrawable gradientDrawable3 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-803493, -3845098});
        GradientDrawable gradientDrawable4 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{2147272292, 2145546547});
        gradientDrawable.setCornerRadius(5.0f);
        gradientDrawable.setStroke(1, -3637191);
        gradientDrawable2.setCornerRadius(5.0f);
        gradientDrawable2.setStroke(1, -1858224);
        gradientDrawable3.setCornerRadius(5.0f);
        gradientDrawable3.setStroke(1, -3042498);
        gradientDrawable4.setCornerRadius(5.0f);
        gradientDrawable4.setStroke(1, 2145625424);
        stateListDrawable.addState(new int[]{R.attr.state_enabled, -16842919, -16842908}, gradientDrawable);
        stateListDrawable.addState(new int[]{R.attr.state_enabled, -16842919, R.attr.state_focused}, gradientDrawable2);
        stateListDrawable.addState(new int[]{R.attr.state_enabled, R.attr.state_pressed, -16842908}, gradientDrawable3);
        stateListDrawable.addState(new int[]{R.attr.state_enabled, R.attr.state_pressed, R.attr.state_focused}, gradientDrawable3);
        stateListDrawable.addState(new int[]{-16842910, -16842919, -16842908}, gradientDrawable4);
        stateListDrawable.addState(new int[]{-16842910, -16842919, R.attr.state_focused}, gradientDrawable4);
        stateListDrawable.addState(new int[]{-16842910, R.attr.state_pressed, -16842908}, gradientDrawable4);
        stateListDrawable.addState(new int[]{-16842910, R.attr.state_pressed, R.attr.state_focused}, gradientDrawable4);
        return stateListDrawable;
    }

    public static ImageView a(Context context, String str) throws Throwable {
        ImageView imageView = new ImageView(context);
        Drawable drawableA = a(com.paypal.android.a.a.j.a.get(str).intValue(), com.paypal.android.a.a.j.b.get(str).intValue());
        imageView.setLayoutParams(new LinearLayout.LayoutParams((int) (((double) drawableA.getIntrinsicWidth()) * Math.pow(PayPal.getInstance().getDensity(), 2.0d)), (int) (((double) drawableA.getIntrinsicHeight()) * Math.pow(PayPal.getInstance().getDensity(), 2.0d))));
        imageView.setImageDrawable(drawableA);
        imageView.setScaleType(ImageView.ScaleType.FIT_XY);
        return imageView;
    }

    public static StateListDrawable b() {
        StateListDrawable stateListDrawable = new StateListDrawable();
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-197380, -3355444});
        GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-3487030, -6645094});
        GradientDrawable gradientDrawable3 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-7302507, -10395036});
        GradientDrawable gradientDrawable4 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{2143996618, 2140838554});
        gradientDrawable.setCornerRadius(5.0f);
        gradientDrawable.setStroke(1, -10066330);
        gradientDrawable2.setCornerRadius(5.0f);
        gradientDrawable2.setStroke(1, -12303292);
        gradientDrawable3.setCornerRadius(5.0f);
        gradientDrawable3.setStroke(1, -13421773);
        gradientDrawable4.setCornerRadius(5.0f);
        gradientDrawable4.setStroke(1, 2135180356);
        stateListDrawable.addState(new int[]{R.attr.state_enabled, -16842919, -16842908}, gradientDrawable);
        stateListDrawable.addState(new int[]{R.attr.state_enabled, -16842919, R.attr.state_focused}, gradientDrawable2);
        stateListDrawable.addState(new int[]{R.attr.state_enabled, R.attr.state_pressed, -16842908}, gradientDrawable3);
        stateListDrawable.addState(new int[]{R.attr.state_enabled, R.attr.state_pressed, R.attr.state_focused}, gradientDrawable3);
        stateListDrawable.addState(new int[]{-16842910, -16842919, -16842908}, gradientDrawable4);
        stateListDrawable.addState(new int[]{-16842910, -16842919, R.attr.state_focused}, gradientDrawable4);
        stateListDrawable.addState(new int[]{-16842910, R.attr.state_pressed, -16842908}, gradientDrawable4);
        stateListDrawable.addState(new int[]{-16842910, R.attr.state_pressed, R.attr.state_focused}, gradientDrawable4);
        return stateListDrawable;
    }
}
