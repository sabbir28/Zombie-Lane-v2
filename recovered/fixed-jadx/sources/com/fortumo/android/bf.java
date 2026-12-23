package com.fortumo.android;

import android.content.Intent;
import android.net.Uri;
import android.view.View;
import android.widget.AdapterView;

/* JADX INFO: loaded from: classes.dex */
final class bf implements AdapterView.OnItemClickListener {
    private /* synthetic */ FortumoActivity a;

    bf(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView adapterView, View view, int i, long j) {
        cz czVar = (cz) ((da) adapterView.getAdapter()).getItem(i);
        if (czVar != null) {
            aa.a("Offer selected");
            aa.a("Offer's download started");
            Uri uri = Uri.parse(czVar.e());
            this.a.dismissDialog(13);
            this.a.showDialog(0);
            this.a.n.a(czVar, this.a.g);
            this.a.startActivity(new Intent("android.intent.action.VIEW", uri));
        }
    }
}
