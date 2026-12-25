package com.fortumo.android;

import android.app.Dialog;
import android.content.DialogInterface;
import android.text.TextUtils;
import android.widget.EditText;
import android.widget.TextView;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
final class ba implements DialogInterface.OnClickListener {
    final /* synthetic */ EditText a;
    final /* synthetic */ FortumoActivity b;

    ba(FortumoActivity fortumoActivity, EditText editText) {
        this.b = fortumoActivity;
        this.a = editText;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i) {
        if (!TextUtils.isEmpty(this.a.getText()) && (TextUtils.isEmpty(this.b.r) || this.a.getText().toString().matches(this.b.r))) {
            EditText editText = (EditText) ((Dialog) dialogInterface).findViewById(42);
            TextView textView = (TextView) ((Dialog) dialogInterface).findViewById(43);
            String string = editText.getText().toString();
            String str = "User entered a value=" + string + " for param=" + this.b.p;
            HashMap map = new HashMap(1);
            map.put(this.b.p, string);
            this.b.n.a(map);
            if (this.b.u && !TextUtils.isEmpty(string)) {
                new bb(this, string).start();
            }
            if (editText != null) {
                editText.setText("");
                editText.setError(null);
                editText.setInputType(1);
                editText.setTransformationMethod(null);
            }
            if (textView != null) {
                textView.setText("");
                return;
            }
            return;
        }
        this.a.getHandler().post(new bc(this));
    }
}
