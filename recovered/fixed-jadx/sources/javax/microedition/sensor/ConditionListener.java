package javax.microedition.sensor;

/* JADX INFO: loaded from: classes.dex */
public interface ConditionListener {
    void conditionMet(SensorConnection sensorConnection, Data data, Condition condition);
}
