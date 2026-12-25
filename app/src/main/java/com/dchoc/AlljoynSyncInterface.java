package com.dchoc;

import org.alljoyn.bus.BusException;
import org.alljoyn.bus.annotation.BusInterface;
import org.alljoyn.bus.annotation.BusSignal;

/* JADX INFO: loaded from: classes.dex */
@BusInterface(name = AllJoynService.NAME_PREFIX)
public interface AlljoynSyncInterface {
    @BusSignal
    void sync(byte[] bArr) throws BusException;
}
