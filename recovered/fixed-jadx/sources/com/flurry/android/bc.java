package com.flurry.android;

import com.dchoc.idead.servlets.ServletRequest;
import java.io.Closeable;
import java.io.File;
import java.io.FileOutputStream;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
final class bc extends an {
    private /* synthetic */ String a;
    private /* synthetic */ InstallReceiver b;

    bc(InstallReceiver installReceiver, String str) {
        this.b = installReceiver;
        this.a = str;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v10 */
    /* JADX WARN: Type inference failed for: r2v11 */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v14 */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v3, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r2v4, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r2v5 */
    /* JADX WARN: Type inference failed for: r2v6 */
    @Override // com.flurry.android.an
    public final void a() throws Throwable {
        ?? r2 = 0;
        r2 = 0;
        List<String> value = null;
        r2 = 0;
        try {
            try {
                File parentFile = this.b.b.getParentFile();
                String str = "dir is..." + parentFile.toString();
                if (parentFile.mkdirs() || parentFile.exists()) {
                    FileOutputStream fileOutputStream = new FileOutputStream(this.b.b);
                    try {
                        fileOutputStream.write(this.a.getBytes());
                        for (Map.Entry<String, List<String>> entry : InstallReceiver.a(InstallReceiver.b(this.b.b)).entrySet()) {
                            StringBuilder sbAppend = new StringBuilder().append("entry: ").append(entry.getKey()).append(ServletRequest.VALUE_SEPARATOR);
                            value = entry.getValue();
                            sbAppend.append(value).toString();
                        }
                        ac.a(fileOutputStream);
                        r2 = value;
                    } catch (Throwable th) {
                        th = th;
                        r2 = fileOutputStream;
                        bm.b("InstallReceiver", "", th);
                        ac.a((Closeable) r2);
                    }
                } else {
                    bm.b("InstallReceiver", "Unable to create persistent dir: " + parentFile);
                    ac.a((Closeable) null);
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Throwable th3) {
            th = th3;
        }
    }
}
