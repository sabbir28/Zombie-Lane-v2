package com.fortumo.android;

import android.app.AlertDialog;
import android.content.Context;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public class fi extends AlertDialog {
    protected View a;
    protected CharSequence b;

    protected fi(Context context) {
        super(context, 16973840);
    }

    @Override // android.app.AlertDialog
    public Button getButton(int i) {
        int i2;
        switch (i) {
            case -3:
                i2 = 8;
                break;
            case -2:
                i2 = 7;
                break;
            case -1:
                i2 = 6;
                break;
            default:
                i2 = i;
                break;
        }
        Button button = (Button) findViewById(i2);
        return button != null ? button : super.getButton(i);
    }

    @Override // android.app.AlertDialog, android.app.Dialog
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().clearFlags(131072);
        setContentView(this.a);
    }

    @Override // android.app.AlertDialog
    public void setMessage(CharSequence charSequence) {
        this.b = charSequence;
    }

    @Override // android.app.AlertDialog, android.app.Dialog
    public void setTitle(CharSequence charSequence) {
        TextView textView = (TextView) findViewById(5);
        if (textView != null) {
            textView.setText(charSequence);
        }
        super.setTitle(charSequence);
    }

    @Override // android.app.AlertDialog
    public void setView(View view) {
        this.a = view;
    }
}
