package com.fortumo.android;

import android.R;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class ez {
    public IOException a;
    public InputStream b;
    public int c;

    public ez() {
    }

    public ez(IOException iOException) {
        this(null, -1, iOException);
    }

    public ez(InputStream inputStream, int i) {
        this(inputStream, i, null);
    }

    private ez(InputStream inputStream, int i, IOException iOException) {
        this.b = inputStream;
        this.c = i;
        this.a = iOException;
    }

    public static Dialog a(Context context, DialogInterface.OnClickListener onClickListener, cy cyVar, FortumoActivity fortumoActivity) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setPositiveButton(eq.a(context, "yes", new String[0]), onClickListener);
        builder.setNeutralButton(eq.a(context, "info", new String[0]), onClickListener);
        builder.setNegativeButton(eq.a(context, "no", new String[0]), onClickListener);
        ScrollView scrollView = new ScrollView(context);
        scrollView.setFillViewport(true);
        scrollView.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        RelativeLayout relativeLayout = new RelativeLayout(context);
        relativeLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        relativeLayout.setPadding(15, 5, 15, 5);
        TextView textView = new TextView(context);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams.addRule(10);
        layoutParams.addRule(9);
        textView.setLayoutParams(layoutParams);
        textView.setId(1);
        textView.setTextSize(2, 18.0f);
        textView.setMaxLines(5);
        Button button = null;
        if (cyVar.e()) {
            button = new Button(context);
            button.setBackgroundResource(R.drawable.btn_dropdown);
            button.setGravity(19);
            RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(-1, -2);
            layoutParams2.addRule(3, 1);
            layoutParams2.addRule(9);
            layoutParams2.addRule(11);
            button.setLayoutParams(layoutParams2);
            button.setId(5);
            button.setOnClickListener(new fa(fortumoActivity));
        }
        ImageView imageView = new ImageView(context);
        RelativeLayout.LayoutParams layoutParams3 = new RelativeLayout.LayoutParams(-2, -2);
        if (cyVar.e()) {
            layoutParams3.addRule(3, 5);
        } else {
            layoutParams3.addRule(3, 1);
        }
        layoutParams3.setMargins(0, 10, 10, 0);
        imageView.setLayoutParams(layoutParams3);
        imageView.setId(4);
        imageView.setImageDrawable(eq.a(context, "logo_normal"));
        TextView textView2 = new TextView(context);
        RelativeLayout.LayoutParams layoutParams4 = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams4.addRule(6, 4);
        layoutParams4.addRule(1, 4);
        textView2.setLayoutParams(layoutParams4);
        textView2.setId(2);
        textView2.setTextSize(2, 18.0f);
        TextView textView3 = new TextView(context);
        RelativeLayout.LayoutParams layoutParams5 = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams5.addRule(3, 2);
        layoutParams5.addRule(5, 2);
        textView3.setLayoutParams(layoutParams5);
        textView3.setId(3);
        textView3.setTextSize(2, 18.0f);
        relativeLayout.addView(textView);
        if (cyVar.e()) {
            relativeLayout.addView(button);
        }
        relativeLayout.addView(imageView);
        relativeLayout.addView(textView2);
        relativeLayout.addView(textView3);
        scrollView.addView(relativeLayout);
        builder.setView(scrollView);
        return builder.create();
    }
}
