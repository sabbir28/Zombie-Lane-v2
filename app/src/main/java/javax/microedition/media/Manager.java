package javax.microedition.media;

import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public class Manager {
    private static BasicPlayer basicPlayer;

    public static Player createPlayer(InputStream inputStream, String str) throws IOException, MediaException {
        basicPlayer = new BasicPlayer(inputStream);
        return basicPlayer;
    }

    public static Player createPlayer(String str) throws IOException, MediaException {
        return new BasicPlayer(str);
    }

    public static String[] getSupportedContentTypes(String str) {
        throw new RuntimeException("method not supported");
    }

    public static String[] getSupportedProtocols(String str) {
        throw new RuntimeException("method not supported");
    }

    public static void playTone(int i, int i2, int i3) throws MediaException {
        throw new RuntimeException("method not supported");
    }
}
