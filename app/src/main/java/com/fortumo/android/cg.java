package com.fortumo.android;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Stack;

/* JADX INFO: loaded from: classes.dex */
public final class cg implements cl {
    private static int b = 100;
    private DialogInterface.OnClickListener c;
    private DialogInterface.OnCancelListener d;
    private cl e;
    private int g;
    private Dialog f = null;
    protected final ArrayList a = new ArrayList();

    static /* synthetic */ void a(cg cgVar) {
        View viewFindViewById;
        boolean z = true;
        if (cgVar.f != null && (viewFindViewById = cgVar.f.findViewById(cgVar.g)) != null) {
            Iterator it = cgVar.a.iterator();
            boolean z2 = true;
            while (it.hasNext()) {
                z2 = ((cn) it.next()).c(viewFindViewById) && z2;
            }
            z = z2;
        }
        if (!z || cgVar.c == null) {
            return;
        }
        cgVar.c.onClick(cgVar.f, -1);
    }

    public cg(Bundle bundle) {
        Object cpVar;
        int i = bundle.getInt("com.fortumo.android.key.PANE_COUNT");
        for (int i2 = 0; i2 < i; i2++) {
            int i3 = bundle.getInt("com.fortumo.android.key.PANE_TYPE" + i2, 0);
            Bundle bundle2 = bundle.getBundle("com.fortumo.android.bundle.PANE" + i2);
            switch (i3) {
                case 1:
                    cpVar = new cm(bundle2);
                    break;
                case 2:
                    cpVar = new cq(bundle2);
                    break;
                case 3:
                    cpVar = new cf(bundle2);
                    break;
                case 4:
                    cpVar = new co(bundle2);
                    break;
                case 5:
                    cpVar = new cr(bundle2);
                    ((cr) cpVar).a(this);
                    break;
                case 6:
                    cpVar = new cp(bundle2);
                    break;
                default:
                    cpVar = null;
                    break;
            }
            if (cpVar != null) {
                this.a.add(cpVar);
            }
        }
    }

    protected cg() {
    }

    protected static String a(Context context, String str) {
        String string = context.getSharedPreferences("com.fortumo.android.PREFS_USER_INPUTS", 0).getString(str, null);
        if (TextUtils.isEmpty(string) && "msisdn".equalsIgnoreCase(str)) {
            return eu.a(context);
        }
        return string;
    }

    public final void a(DialogInterface.OnCancelListener onCancelListener) {
        this.d = onCancelListener;
    }

    public final void a(DialogInterface.OnClickListener onClickListener) {
        this.c = onClickListener;
    }

    public final void a(cl clVar) {
        this.e = clVar;
    }

    public final Bundle a() {
        View viewFindViewById;
        int i;
        if (this.f == null) {
            viewFindViewById = null;
        } else {
            viewFindViewById = this.f.findViewById(this.g);
        }
        Bundle bundle = new Bundle();
        bundle.putInt("com.fortumo.android.key.PANE_COUNT", this.a.size());
        for (int i2 = 0; i2 < this.a.size(); i2++) {
            cn cnVar = (cn) this.a.get(i2);
            if (cnVar instanceof cq) {
                i = 2;
            } else if (cnVar instanceof cm) {
                i = 1;
            } else if (cnVar instanceof cf) {
                i = 3;
            } else if (cnVar instanceof co) {
                i = 4;
            } else if (cnVar instanceof cr) {
                i = 5;
            } else {
                i = cnVar instanceof cp ? 6 : 0;
            }
            bundle.putInt("com.fortumo.android.key.PANE_TYPE" + i2, i);
            bundle.putBundle("com.fortumo.android.bundle.PANE" + i2, viewFindViewById != null ? cnVar.b(viewFindViewById) : cnVar.b());
        }
        return bundle;
    }

    public final Dialog a(Context context) {
        AlertDialog.Builder builder;
        if ("".equals("piggybank")) {
            builder = new fe(context);
        } else {
            builder = new AlertDialog.Builder(context);
        }
        builder.setView(b(context));
        builder.setCancelable(true);
        builder.setPositiveButton(eq.a(context, "ok", new String[0]), (DialogInterface.OnClickListener) null);
        this.f = builder.create();
        return this.f;
    }

    public final Map b() {
        View viewFindViewById;
        HashMap map = new HashMap();
        if (this.f != null && (viewFindViewById = this.f.findViewById(this.g)) != null) {
            if (this.f != null) {
                SharedPreferences.Editor editorEdit = this.f.getContext().getSharedPreferences("com.fortumo.android.PREFS_USER_INPUTS", 0).edit();
                for (cn cnVar : this.a) {
                    String strA = cnVar.a();
                    String strA2 = cnVar.a(viewFindViewById);
                    if (!TextUtils.isEmpty(strA) && !TextUtils.isEmpty(strA2)) {
                        if (cnVar.c()) {
                            editorEdit.putString(strA, strA2);
                        }
                        map.put(strA, strA2);
                    }
                }
                es.a(editorEdit);
            }
            return map;
        }
        return map;
    }

    protected static int c() {
        int i = b;
        b = i + 1;
        return i;
    }

    public final void a(Context context, Dialog dialog) {
        if (dialog != this.f) {
            dialog.setContentView(b(context));
        }
        Button button = ((AlertDialog) dialog).getButton(-1);
        if (button == null) {
            dialog.show();
            button = ((AlertDialog) dialog).getButton(-1);
            if (button == null) {
                String strA = eq.a(context, "ok", new String[0]);
                Stack stack = new Stack();
                stack.push(dialog.getWindow().getDecorView());
                while (!stack.isEmpty()) {
                    View view = (View) stack.pop();
                    if (view instanceof ViewGroup) {
                        ViewGroup viewGroup = (ViewGroup) view;
                        for (int i = 0; i < viewGroup.getChildCount(); i++) {
                            View childAt = viewGroup.getChildAt(i);
                            if ((childAt instanceof Button) && strA.equalsIgnoreCase(((Button) childAt).getText().toString())) {
                                button = (Button) childAt;
                            } else {
                                stack.push(childAt);
                            }
                        }
                    }
                }
                button = null;
            }
        }
        button.setOnClickListener(new ch(this));
        dialog.setOnCancelListener(new ci(this));
    }

    private View b(Context context) {
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        int iC = c();
        this.g = iC;
        linearLayout.setId(iC);
        int iA = eq.a(context, 4.0f);
        linearLayout.setPadding(iA, iA, iA * 2, iA);
        for (cn cnVar : this.a) {
            if (cnVar.a(context) != null) {
                linearLayout.addView(cnVar.a(context));
            }
        }
        ScrollView scrollView = new ScrollView(context);
        scrollView.addView(linearLayout);
        return scrollView;
    }

    @Override // com.fortumo.android.cl
    public final void a(String str) {
        if (this.e != null) {
            this.e.a(str);
        }
    }
}
