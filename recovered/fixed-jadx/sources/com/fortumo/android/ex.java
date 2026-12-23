package com.fortumo.android;

import android.R;
import android.content.Context;
import android.text.Html;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.CheckedTextView;

/* JADX INFO: loaded from: classes.dex */
public final class ex extends BaseAdapter {
    private String[] a;
    private String[] b;
    private Context c;
    private LayoutInflater d;

    public ex(Context context, String[] strArr, String[] strArr2) {
        this.a = strArr;
        this.b = strArr2;
        this.c = context;
        this.d = (LayoutInflater) context.getSystemService("layout_inflater");
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        return this.a.length;
    }

    @Override // android.widget.Adapter
    public final Object getItem(int i) {
        return this.a[i];
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i) {
        return i;
    }

    @Override // android.widget.Adapter
    public final View getView(int i, View view, ViewGroup viewGroup) {
        ey eyVar;
        CheckedTextView checkedTextView;
        if (view == null || view.getTag() == null) {
            CheckedTextView checkedTextView2 = (CheckedTextView) this.d.inflate(R.layout.simple_list_item_single_choice, (ViewGroup) null);
            int iA = eq.a(this.c, 9.0f);
            int iA2 = eq.a(this.c, 6.0f);
            checkedTextView2.setPadding(iA, iA2, iA, iA2);
            checkedTextView2.setTextSize(1, 18.0f);
            ey eyVar2 = new ey();
            checkedTextView2.setTag(eyVar2);
            eyVar = eyVar2;
            checkedTextView = checkedTextView2;
        } else {
            ey eyVar3 = (ey) view.getTag();
            checkedTextView = (CheckedTextView) view;
            eyVar = eyVar3;
        }
        String str = (i < 0 || i >= this.a.length) ? null : this.a[i];
        String str2 = (i < 0 || i >= this.b.length) ? null : this.b[i];
        if (!TextUtils.equals(str, eyVar.a) || !TextUtils.equals(str2, eyVar.b)) {
            if (TextUtils.isEmpty(str2)) {
                checkedTextView.setText(Html.fromHtml(String.format("<font color='#000000'>%s</font>", str)));
            } else {
                checkedTextView.setText(Html.fromHtml(String.format("<font color='#000000'>%s</font><br><small><font color='#006010'>%s</small></font>", str, str2)));
            }
            eyVar.a = str;
            eyVar.b = str2;
        }
        return checkedTextView;
    }
}
