package org.alljoyn.bus;

/* JADX INFO: loaded from: classes.dex */
public interface AuthListener {

    public static class AuthRequest {
        protected Credentials credentials;

        private AuthRequest() {
        }
    }

    public static class CertificateRequest extends AuthRequest {
        CertificateRequest(Credentials credentials) {
            super();
            this.credentials = credentials;
        }

        public void setCertificateChain(String str) {
            this.credentials.certificateChain = str;
        }
    }

    public static class Credentials {
        String certificateChain;
        Integer expiration;
        byte[] logonEntry;
        byte[] password;
        String privateKey;
        String userName;

        Credentials() {
        }
    }

    public static class ExpirationRequest extends AuthRequest {
        ExpirationRequest(Credentials credentials) {
            super();
            this.credentials = credentials;
        }

        public void setExpiration(int i) {
            this.credentials.expiration = Integer.valueOf(i);
        }
    }

    public static class LogonEntryRequest extends AuthRequest {
        LogonEntryRequest(Credentials credentials) {
            super();
            this.credentials = credentials;
        }

        public void setLogonEntry(char[] cArr) {
            this.credentials.logonEntry = BusAttachment.encode(cArr);
        }
    }

    public static class PasswordRequest extends AuthRequest {
        private boolean isNew;
        private boolean isOneTime;

        PasswordRequest(Credentials credentials, boolean z, boolean z2) {
            super();
            this.credentials = credentials;
            this.isNew = z;
            this.isOneTime = z2;
        }

        public boolean isNewPassword() {
            return this.isNew;
        }

        public boolean isOneTimePassword() {
            return this.isOneTime;
        }

        public void setPassword(char[] cArr) {
            this.credentials.password = BusAttachment.encode(cArr);
        }
    }

    public static class PrivateKeyRequest extends AuthRequest {
        PrivateKeyRequest(Credentials credentials) {
            super();
            this.credentials = credentials;
        }

        public void setPrivateKey(String str) {
            this.credentials.privateKey = str;
        }
    }

    public static class UserNameRequest extends AuthRequest {
        UserNameRequest(Credentials credentials) {
            super();
            this.credentials = credentials;
        }

        public void setUserName(String str) {
            this.credentials.userName = str;
        }
    }

    public static class VerifyRequest extends AuthRequest {
        private String certificateChain;

        VerifyRequest(String str) {
            super();
            this.certificateChain = str;
        }

        public String getCertificateChain() {
            return this.certificateChain;
        }
    }

    void completed(String str, String str2, boolean z);

    boolean requested(String str, String str2, int i, String str3, AuthRequest[] authRequestArr);
}
