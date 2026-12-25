package org.alljoyn.bus;

import java.lang.reflect.Method;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.alljoyn.bus.annotation.AccessPermission;
import org.alljoyn.bus.annotation.BusInterface;
import org.alljoyn.bus.annotation.BusMethod;
import org.alljoyn.bus.annotation.BusProperty;
import org.alljoyn.bus.annotation.BusSignal;
import org.alljoyn.bus.annotation.Secure;

/* JADX INFO: loaded from: classes.dex */
class InterfaceDescription {
    private static final int INVALID = 0;
    private static final int METHOD_CALL = 1;
    private static final int READ = 1;
    private static final int RW = 3;
    private static final int SIGNAL = 4;
    private static final int WRITE = 2;
    private long handle;
    private List<Method> members = new ArrayList();
    private Map<String, Property> properties = new HashMap();

    private native void activate();

    private native Status addMember(int i, String str, String str2, String str3, int i2, String str4);

    private native Status addProperty(String str, String str2, int i);

    private native Status create(BusAttachment busAttachment, String str, boolean z, int i, int i2);

    private class Property {
        public Method get;
        public String name;
        public Method set;
        public String signature;

        public Property(String str, String str2) {
            this.name = str;
            this.signature = str2;
        }
    }

    private Method getMember(String str) {
        for (Method method : this.members) {
            if (getName(method).equals(str)) {
                return method;
            }
        }
        return null;
    }

    private Method[] getProperty(String str) {
        for (Property property : this.properties.values()) {
            if (property.name.equals(str)) {
                return new Method[]{property.get, property.set};
            }
        }
        return null;
    }

    public Status create(BusAttachment busAttachment, Class<?> cls) throws AnnotationBusException {
        Status properties = getProperties(cls);
        if (properties == Status.OK) {
            Status members = getMembers(cls);
            if (members == Status.OK) {
                Status statusCreate = create(busAttachment, getName(cls), cls.getAnnotation(Secure.class) != null, this.properties.size(), this.members.size());
                if (statusCreate == Status.OK) {
                    Status statusAddProperties = addProperties(cls);
                    if (statusAddProperties == Status.OK) {
                        Status statusAddMembers = addMembers(cls);
                        if (statusAddMembers == Status.OK) {
                            activate();
                            return Status.OK;
                        }
                        return statusAddMembers;
                    }
                    return statusAddProperties;
                }
                return statusCreate;
            }
            return members;
        }
        return properties;
    }

    private Status getProperties(Class<?> cls) throws AnnotationBusException {
        for (Method method : cls.getMethods()) {
            if (method.getAnnotation(BusProperty.class) != null) {
                String name = getName(method);
                Property property = this.properties.get(name);
                if (property == null) {
                    property = new Property(name, getPropertySig(method));
                } else if (!property.signature.equals(getPropertySig(method))) {
                    return Status.BAD_ANNOTATION;
                }
                if (method.getName().startsWith("get")) {
                    property.get = method;
                } else if (method.getName().startsWith("set") && method.getGenericReturnType().equals(Void.TYPE)) {
                    property.set = method;
                } else {
                    return Status.BAD_ANNOTATION;
                }
                this.properties.put(name, property);
            }
        }
        return Status.OK;
    }

    private Status addProperties(Class<?> cls) throws AnnotationBusException {
        for (Property property : this.properties.values()) {
            Status statusAddProperty = addProperty(property.name, property.signature, (property.get != null ? 1 : 0) | (property.set != null ? 2 : 0));
            if (statusAddProperty != Status.OK) {
                return statusAddProperty;
            }
        }
        return Status.OK;
    }

    private Status getMembers(Class<?> cls) throws AnnotationBusException {
        for (Method method : cls.getMethods()) {
            if (method.getAnnotation(BusMethod.class) != null) {
                this.members.add(method);
            } else if (method.getAnnotation(BusSignal.class) != null) {
                this.members.add(method);
            }
        }
        return Status.OK;
    }

    private Status addMembers(Class<?> cls) throws AnnotationBusException {
        int iAnnotation;
        int i;
        for (Method method : this.members) {
            String strValue = null;
            BusMethod busMethod = (BusMethod) method.getAnnotation(BusMethod.class);
            BusSignal busSignal = (BusSignal) method.getAnnotation(BusSignal.class);
            AccessPermission accessPermission = (AccessPermission) method.getAnnotation(AccessPermission.class);
            if (busMethod != null) {
                iAnnotation = busMethod.annotation();
                i = 1;
            } else if (busSignal != null) {
                i = 4;
                iAnnotation = busSignal.annotation();
            } else {
                iAnnotation = 0;
                i = 0;
            }
            if (i != 0) {
                if (accessPermission != null) {
                    strValue = accessPermission.value();
                }
                Status statusAddMember = addMember(i, getName(method), getInputSig(method), getOutSig(method), iAnnotation, strValue);
                if (statusAddMember != Status.OK) {
                    return statusAddMember;
                }
            }
        }
        return Status.OK;
    }

    public static Status create(BusAttachment busAttachment, Class<?>[] clsArr, List<InterfaceDescription> list) throws AnnotationBusException {
        for (Class<?> cls : clsArr) {
            if (!"org.freedesktop.DBus.Properties".equals(getName(cls)) && cls.getAnnotation(BusInterface.class) != null) {
                InterfaceDescription interfaceDescription = new InterfaceDescription();
                Status statusCreate = interfaceDescription.create(busAttachment, cls);
                if (statusCreate == Status.OK) {
                    list.add(interfaceDescription);
                } else {
                    return statusCreate;
                }
            }
        }
        return Status.OK;
    }

    public static String getName(Class<?> cls) {
        BusInterface busInterface = (BusInterface) cls.getAnnotation(BusInterface.class);
        return (busInterface == null || busInterface.name().length() <= 0) ? cls.getName() : busInterface.name();
    }

    public static String getName(Method method) {
        BusMethod busMethod = (BusMethod) method.getAnnotation(BusMethod.class);
        if (busMethod != null && busMethod.name().length() > 0) {
            return busMethod.name();
        }
        BusSignal busSignal = (BusSignal) method.getAnnotation(BusSignal.class);
        if (busSignal != null && busSignal.name().length() > 0) {
            return busSignal.name();
        }
        BusProperty busProperty = (BusProperty) method.getAnnotation(BusProperty.class);
        if (busProperty != null) {
            if (busProperty.name().length() > 0) {
                return busProperty.name();
            }
            return method.getName().substring(3);
        }
        return method.getName();
    }

    public static String getInputSig(Method method) throws AnnotationBusException {
        BusMethod busMethod = (BusMethod) method.getAnnotation(BusMethod.class);
        if (busMethod != null && busMethod.signature().length() > 0) {
            return Signature.typeSig(method.getGenericParameterTypes(), busMethod.signature());
        }
        BusSignal busSignal = (BusSignal) method.getAnnotation(BusSignal.class);
        if (busSignal != null && busSignal.signature().length() > 0) {
            return Signature.typeSig(method.getGenericParameterTypes(), busSignal.signature());
        }
        return Signature.typeSig(method.getGenericParameterTypes(), (String) null);
    }

    public static String getOutSig(Method method) throws AnnotationBusException {
        BusMethod busMethod = (BusMethod) method.getAnnotation(BusMethod.class);
        if (busMethod != null && busMethod.replySignature().length() > 0) {
            return Signature.typeSig(method.getGenericReturnType(), busMethod.replySignature());
        }
        BusSignal busSignal = (BusSignal) method.getAnnotation(BusSignal.class);
        if (busSignal != null && busSignal.replySignature().length() > 0) {
            return Signature.typeSig(method.getGenericReturnType(), busSignal.replySignature());
        }
        return Signature.typeSig(method.getGenericReturnType(), (String) null);
    }

    public static String getPropertySig(Method method) throws AnnotationBusException {
        Type genericReturnType;
        if (method.getName().startsWith("get")) {
            genericReturnType = method.getGenericReturnType();
        } else {
            genericReturnType = method.getName().startsWith("set") ? method.getGenericParameterTypes()[0] : null;
        }
        BusProperty busProperty = (BusProperty) method.getAnnotation(BusProperty.class);
        if (busProperty != null && busProperty.signature().length() > 0) {
            return Signature.typeSig(genericReturnType, busProperty.signature());
        }
        return Signature.typeSig(genericReturnType, (String) null);
    }
}
