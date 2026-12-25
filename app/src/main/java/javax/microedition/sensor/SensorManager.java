package javax.microedition.sensor;

import javax.microedition.midlet.MIDlet;

/* JADX INFO: loaded from: classes.dex */
public class SensorManager {
    public static String CONTEXT_ACCELERATION = "acceleration";
    private static android.hardware.SensorManager androidSensorManager;
    private static MIDlet theMidlet;

    public static SensorInfo[] findSensors(String str, String str2) {
        if (str.equalsIgnoreCase(CONTEXT_ACCELERATION)) {
            theMidlet = MIDlet.getMIDletInstance();
            androidSensorManager = (android.hardware.SensorManager) theMidlet.getSystemService("sensor");
            AccelerometerConnection accelerometerConnection = new AccelerometerConnection();
            if (androidSensorManager.registerListener(accelerometerConnection, 2)) {
                androidSensorManager.unregisterListener(accelerometerConnection);
                return new SensorInfo[]{new AccelerometerInfo()};
            }
        }
        return new SensorInfo[0];
    }
}
