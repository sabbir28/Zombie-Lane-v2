package com.paypal.android.a;

import android.content.Context;
import android.content.pm.PackageManager;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.telephony.TelephonyManager;
import com.dchoc.compat.Compat;
import com.dchoc.idead.servlets.Servlets;
import com.facebook.internal.ServerProtocol;
import com.paypal.android.MEP.PayPal;
import com.paypal.android.MEP.PayPalActivity;
import com.paypal.android.MEP.PayPalInvoiceItem;
import com.paypal.android.MEP.PayPalPreapproval;
import com.paypal.android.MEP.PayPalReceiverDetails;
import java.io.ByteArrayInputStream;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.math.BigDecimal;
import java.nio.charset.Charset;
import java.nio.charset.IllegalCharsetNameException;
import java.nio.charset.UnsupportedCharsetException;
import java.util.ArrayList;
import java.util.Hashtable;
import java.util.Vector;
import javax.xml.parsers.DocumentBuilderFactory;
import junit.framework.Assert;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

/* JADX INFO: loaded from: classes.dex */
public final class m {
    private static String[] a = {"+1", "+27", "+30", "+31", "+32", "+33", "+34", "+36", "+39", "+41", "+43", "+44", "+45", "+46", "+47", "+48", "+49", "+52", "+54", "+55", "+56", "+58", "+60", "+61", "+64", "+65", "+66", "+81", "+82", "+86", "+90", "+91", "+351", "+352", "+353", "+354", "+356", "+357", "+358", "+370", "+371", "+372", "+377", "+386", "+420", "+421", "+506", "+593", "+598", "+852", "+886", "+972"};

    public static String a() {
        String str;
        String str2;
        String packageName;
        Exception exc;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        String str9;
        String str10;
        String str11;
        String str12;
        String strB = "";
        String strB2 = "";
        String strB3 = "";
        String strB4 = "";
        String strB5 = "";
        String str13 = "";
        String strB6 = "";
        String str14 = "";
        String str15 = "";
        String str16 = "";
        String str17 = "";
        try {
            strB = b.b(PayPal.getInstance().getAppID());
            TelephonyManager telephonyManager = (TelephonyManager) PayPal.getInstance().getParentContext().getSystemService("phone");
            str15 = "MEID";
            str17 = "AndroidCDMA";
            if (telephonyManager.getPhoneType() == 1) {
                str15 = "IMEI";
                str17 = "AndroidGSM";
            }
            String deviceId = Compat.getDeviceId(telephonyManager);
            str14 = "Phone";
            if (deviceId == null) {
                deviceId = ((WifiManager) PayPal.getInstance().getParentContext().getSystemService("wifi")).getConnectionInfo().getMacAddress();
                str15 = "MAC";
                str17 = "AndroidGSM";
                str14 = "Tablet";
            }
            strB3 = b.b(deviceId);
            strB5 = b.b(Build.DEVICE);
            strB4 = b.b(Build.MODEL);
            str13 = "Android";
            strB6 = b.b(Build.VERSION.SDK);
            strB2 = b.b(PayPal.getVersionWithoutBuild());
            packageName = PayPal.getInstance().getParentContext().getPackageName();
            try {
                Context parentContext = PayPal.getInstance().getParentContext();
                PackageManager packageManager = parentContext.getPackageManager();
                String string = packageManager.getPackageInfo(parentContext.getPackageName(), 0).applicationInfo.loadLabel(packageManager).toString();
                if (string == null || string.length() <= 0) {
                    string = packageName;
                }
                if (string == null) {
                    string = packageName;
                }
                try {
                    str12 = string;
                    str4 = str15;
                    str5 = str14;
                    str6 = strB6;
                    str7 = "Android";
                    str8 = strB5;
                    str9 = strB4;
                    str10 = strB3;
                    str11 = strB3.equals("000000000000000") ? "true" : Servlets.PARAMETER_FALSE;
                    str = str17;
                    str3 = packageName;
                } catch (Exception e) {
                    exc = e;
                    str = str17;
                    str2 = string;
                    str16 = packageName;
                    exc.printStackTrace();
                    String str18 = str2;
                    str3 = str16;
                    str4 = str15;
                    str5 = str14;
                    str6 = strB6;
                    str7 = str13;
                    str8 = strB5;
                    str9 = strB4;
                    str10 = strB3;
                    str11 = Servlets.PARAMETER_FALSE;
                    str12 = str18;
                }
            } catch (Exception e2) {
                exc = e2;
                str16 = packageName;
                str = str17;
                str2 = packageName;
            }
        } catch (Exception e3) {
            str = str17;
            str2 = "";
            packageName = "";
            exc = e3;
        }
        StringBuilder sb = new StringBuilder();
        sb.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>").append("<soap:Envelope ").append("xmlns:soap=\"http://schemas.xmlsoap.org/soap/envelope/\" ").append("xmlns:xsl=\"http://www.w3.org/1999/XSL/Transform\" ").append("xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" ").append("xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" ").append("xmlns:GMAdapter=\"http://svcs.paypal.com/mobile/adapter/types/pt\" ").append("xmlns:tns1=\"http://svcs.paypal.com/types/common\" ").append("xmlns:jaxb=\"http://java.sun.com/xml/ns/jaxb\" ").append("xmlns:annox=\"http://annox.dev.java.net\" ").append("xmlns:ov=\"http://annox.dev.java.net/net.sf.oval.constraint\" ").append("xsl:version=\"1.0\">").append("<soap:Body>").append("<DeviceInterrogationRequest>");
        a(sb, ServerProtocol.FALLBACK_DIALOG_PARAM_VERSION, "2.0");
        a(sb, "paypalAppId", strB);
        a(sb, "mplVersion", strB2);
        a(sb, "deviceReferenceToken", d("DeviceReferenceToken"));
        sb.append("<deviceDetails>").append("<deviceId>");
        a(sb, "deviceIdType", str4);
        a(sb, "deviceIdentifier", str10);
        sb.append("</deviceId>");
        a(sb, "deviceName", str8);
        a(sb, "deviceModel", str9);
        a(sb, "systemName", str7);
        a(sb, "systemVersion", str6);
        a(sb, "deviceCategory", str5);
        a(sb, "deviceSimulator", str11);
        sb.append("</deviceDetails>");
        sb.append("<embeddingApplicationDetails>");
        a(sb, "deviceAppId", packageName);
        a(sb, "deviceAppName", str3);
        a(sb, "deviceAppDisplayName", str12);
        a(sb, "clientPlatform", str);
        a(sb, "deviceAppVersion", strB2);
        sb.append("</embeddingApplicationDetails>");
        sb.append("<securityDetails>");
        a(sb, "applicationNonce", e());
        a(sb, "deviceNonce", d());
        sb.append("</securityDetails>");
        sb.append("</DeviceInterrogationRequest>");
        sb.append("</soap:Body>");
        sb.append("</soap:Envelope>");
        return sb.toString();
    }

    public static String a(Hashtable<String, Object> hashtable) {
        StringBuilder sb = new StringBuilder();
        sb.append("<soapenv:Envelope xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\">\n").append("<soapenv:Body id=\"_0\">\n").append("<ns2:ExecutePaymentRequest xmlns:ns2=\"http://svcs.paypal.com/types/ap\">\n");
        a(sb, "payKey", b.b((String) hashtable.get("PayKey")));
        sb.append("<requestEnvelope>\n");
        a(sb, "errorLanguage", PayPalActivity._paypal.getLanguage());
        sb.append("</requestEnvelope>\n");
        b(sb, "actionType", (String) hashtable.get("ActionType"));
        b(sb, "fundingPlanId", (String) hashtable.get("FundingPlanId"));
        sb.append("</ns2:ExecutePaymentRequest>").append("</soapenv:Body>\n").append("</soapenv:Envelope>");
        return sb.toString();
    }

    public static String a(Hashtable<String, Object> hashtable, String str) throws n {
        String str2 = (String) hashtable.get("NewPhone");
        StringBuilder sb = new StringBuilder();
        sb.append("<soapenv:Envelope xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\"").append(" xmlns:pt=\"http://svcs.paypal.com/mobile/adapter/types/pt\">").append("<soapenv:Header/>").append("<soapenv:Body>").append("<pt:DeviceCreatePinRequest>");
        a(sb, "sessionToken", b.n());
        a(sb, ServerProtocol.FALLBACK_DIALOG_PARAM_VERSION, "1.0");
        sb.append("<phone>");
        a(sb, "countryCode", b.f(str2));
        a(sb, "phoneNumber", b.e(str2));
        sb.append("</phone>");
        a(sb, "pin", str);
        sb.append("<securityDetails>");
        a(sb, "applicationNonce", e());
        a(sb, "deviceNonce", d());
        sb.append("</securityDetails>");
        sb.append("</pt:DeviceCreatePinRequest>").append("</soapenv:Body>").append("</soapenv:Envelope>");
        return sb.toString();
    }

    public static String a(NodeList nodeList) {
        String str = "";
        for (int i = 0; i < nodeList.getLength(); i++) {
            str = str + nodeList.item(i).getNodeValue();
        }
        return str;
    }

    protected static StringBuilder a(StringBuilder sb, String str, String str2) {
        sb.append("<").append(str).append(">").append(str2).append("</").append(str).append(">");
        return sb;
    }

    protected static StringBuilder a(StringBuilder sb, String str, boolean z) {
        sb.append("<").append(str).append(">").append(z ? "true" : Servlets.PARAMETER_FALSE).append("</").append(str).append(">");
        return sb;
    }

    private static void a(String str, String str2) {
        try {
            FileOutputStream fileOutputStreamOpenFileOutput = PayPal.getInstance().getParentContext().openFileOutput(str, 2);
            fileOutputStreamOpenFileOutput.write(str2.getBytes());
            fileOutputStreamOpenFileOutput.flush();
            fileOutputStreamOpenFileOutput.close();
        } catch (FileNotFoundException e) {
            e.printStackTrace();
        } catch (IOException e2) {
        }
    }

    private static void a(Hashtable<String, Object> hashtable, Node node, String str) {
        String nodeValue = node.getChildNodes().item(0).getNodeValue();
        hashtable.put(str, nodeValue);
        a("DeviceReferenceToken", nodeValue);
    }

    public static void a(Document document) throws f {
        NodeList elementsByTagName = document.getElementsByTagName("securityDetails");
        if (elementsByTagName.getLength() != 1) {
            throw new f("Not exactly one securityDetails tag");
        }
        a(elementsByTagName.item(0));
    }

    private static void a(Node node) {
        NodeList childNodes = node.getChildNodes();
        for (int i = 0; i < childNodes.getLength(); i++) {
            Node nodeItem = childNodes.item(i);
            String nodeName = nodeItem.getNodeName();
            if (nodeItem.getChildNodes().getLength() > 0) {
                String nodeValue = nodeItem.getChildNodes().item(0).getNodeValue();
                if (nodeName.compareTo("applicationNonce") == 0) {
                    a("AppNonce", nodeValue);
                }
                if (nodeName.compareTo("deviceNonce") == 0) {
                    a("DeviceNonce", nodeValue);
                }
            }
        }
    }

    public static boolean a(String str, Hashtable<String, Object> hashtable) {
        try {
            Document document = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(str.getBytes("UTF-8")));
            NodeList elementsByTagName = document.getElementsByTagName("responseEnvelope");
            if (elementsByTagName.getLength() == 0) {
                return false;
            }
            Element element = (Element) elementsByTagName.item(0);
            NodeList elementsByTagName2 = element.getElementsByTagName("timestamp");
            if (elementsByTagName2.getLength() == 0) {
                return false;
            }
            hashtable.put("TimeStamp", a(((Element) elementsByTagName2.item(0)).getChildNodes()));
            NodeList elementsByTagName3 = element.getElementsByTagName("ack");
            if (elementsByTagName3.getLength() == 0) {
                return false;
            }
            hashtable.put("Ack", a(((Element) elementsByTagName3.item(0)).getChildNodes()));
            NodeList elementsByTagName4 = element.getElementsByTagName("correlationId");
            if (elementsByTagName4.getLength() == 0) {
                return false;
            }
            hashtable.put("CorrelationId", a(((Element) elementsByTagName4.item(0)).getChildNodes()));
            NodeList elementsByTagName5 = element.getElementsByTagName("build");
            if (elementsByTagName5.getLength() == 0) {
                return false;
            }
            hashtable.put("Build", a(((Element) elementsByTagName5.item(0)).getChildNodes()));
            NodeList elementsByTagName6 = document.getElementsByTagName("payKey");
            if (elementsByTagName6.getLength() == 0) {
                return false;
            }
            hashtable.put("PayKey", a(((Element) elementsByTagName6.item(0)).getChildNodes()));
            NodeList elementsByTagName7 = document.getElementsByTagName("paymentExecStatus");
            if (elementsByTagName7.getLength() == 0) {
                return false;
            }
            hashtable.put("PaymentExecStatus", a(((Element) elementsByTagName7.item(0)).getChildNodes()));
            NodeList elementsByTagName8 = document.getElementsByTagName("defaultFundingPlan");
            if (elementsByTagName8.getLength() != 0) {
                hashtable.put("DefaultFundingPlan", com.paypal.android.a.a.c.a((Element) elementsByTagName8.item(0)));
            }
            NodeList elementsByTagName9 = document.getElementsByTagName("payErrorList");
            return elementsByTagName9.getLength() <= 0 || ((Element) elementsByTagName9.item(0)).getElementsByTagName("payError").getLength() != 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static boolean a(Document document, Hashtable<String, Object> hashtable) {
        PayPal payPal = PayPal.getInstance();
        try {
            NodeList elementsByTagName = document.getElementsByTagName("ns2:DeviceInterrogationResponse");
            for (int i = 0; i < elementsByTagName.getLength(); i++) {
                NodeList childNodes = elementsByTagName.item(i).getChildNodes();
                for (int i2 = 0; i2 < childNodes.getLength(); i2++) {
                    Node nodeItem = childNodes.item(i2);
                    String nodeName = nodeItem.getNodeName();
                    if (nodeName.equals("payButtonEnable")) {
                        hashtable.put(nodeName, nodeItem.getChildNodes().item(0).getNodeValue());
                    } else if (nodeName.equals("deviceReferenceToken")) {
                        a(hashtable, nodeItem, nodeName);
                    } else if (nodeName.equals("deviceAuthDetails")) {
                        NodeList childNodes2 = nodeItem.getChildNodes();
                        for (int i3 = 0; i3 < childNodes2.getLength(); i3++) {
                            Node nodeItem2 = childNodes2.item(i3);
                            String nodeName2 = nodeItem2.getNodeName();
                            if (nodeItem2.getChildNodes().getLength() > 0) {
                                String nodeValue = nodeItem2.getChildNodes().item(0).getNodeValue();
                                if (nodeValue == null) {
                                    nodeValue = "";
                                }
                                if (nodeName2.equals("userName")) {
                                    payPal.setAccountName(nodeValue);
                                } else if (nodeName2.equals("email")) {
                                    payPal.setAccountEmail(nodeValue);
                                } else if (nodeName2.equals("phone")) {
                                    NodeList childNodes3 = nodeItem2.getChildNodes();
                                    Assert.assertTrue("Bad XML, <phone> doesn't have 2 children", childNodes3.getLength() == 2);
                                    NodeList childNodes4 = childNodes3.item(0).getChildNodes();
                                    payPal.setAccountCountryDialingCode(childNodes4.getLength() > 0 ? childNodes4.item(0).getNodeValue() : "");
                                    NodeList childNodes5 = childNodes3.item(1).getChildNodes();
                                    payPal.setAccountPhone("+" + b.m() + (childNodes5.getLength() > 0 ? childNodes5.item(0).getNodeValue() : ""));
                                } else if (nodeName2.equals("authMethod")) {
                                    int i4 = Integer.parseInt(nodeValue);
                                    payPal.setAuthMethod(i4);
                                    payPal.setIsRememberMe(i4 == 2);
                                } else if (nodeName2.equals("authSetting")) {
                                    payPal.setAuthSetting(Integer.parseInt(nodeValue));
                                }
                            }
                        }
                    } else if (nodeName.equals("securityDetails")) {
                        a(nodeItem);
                    }
                }
            }
            return true;
        } catch (Exception e) {
            PayPal.loge("XMLBuilder", "parseAuthenticationRequest caught exception " + e.getMessage());
            return false;
        }
    }

    public static String[] a(String str) {
        String[] strArr;
        int i = 0;
        Vector vector = new Vector();
        try {
            NodeList elementsByTagName = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(str.getBytes("UTF-8"))).getElementsByTagName("parameter");
            if (elementsByTagName == null || elementsByTagName.getLength() == 0) {
                return null;
            }
            for (int i2 = 0; i2 < elementsByTagName.getLength(); i2++) {
                vector.add(elementsByTagName.item(i2).getChildNodes().item(0).getNodeValue());
            }
            while (true) {
                int i3 = i;
                if (i3 >= vector.size()) {
                    return strArr;
                }
                strArr[i3] = (String) vector.get(i3);
                i = i3 + 1;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        strArr = new String[vector.size()];
    }

    public static String b() {
        return d("DeviceReferenceToken");
    }

    public static String b(String str) {
        try {
            NodeList elementsByTagName = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(str.getBytes("UTF-8"))).getElementsByTagName("TransactionID");
            if (elementsByTagName == null || elementsByTagName.getLength() == 0) {
                return null;
            }
            return elementsByTagName.item(0).getChildNodes().item(0).getNodeValue();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static String b(Hashtable<String, Object> hashtable) {
        String language = PayPalActivity._paypal.getLanguage();
        com.paypal.android.a.a.e eVar = (com.paypal.android.a.a.e) hashtable.get("ClientDetails");
        String str = (String) hashtable.get("CurrencyCode");
        String str2 = (String) hashtable.get("DateOfMonth");
        String str3 = (String) hashtable.get("DayOfWeek");
        String str4 = (String) hashtable.get("EndingDate");
        String strB = b.b((String) hashtable.get("IpnNotificationUrl"));
        String str5 = (String) hashtable.get("MaxAmountPerPayment");
        String str6 = (String) hashtable.get("MaxNumberOfPayments");
        String str7 = (String) hashtable.get("MaxNumberOfPaymentsPerPeriod");
        String str8 = (String) hashtable.get("MaxTotalAmountOfAllPayments");
        String strB2 = b.b((String) hashtable.get("Memo"));
        String str9 = (String) hashtable.get("PaymentPeriod");
        String str10 = (String) hashtable.get("PinType");
        String strB3 = b.b((String) hashtable.get("SenderEmail"));
        String str11 = "<soapenv:Envelope xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\">\n<soapenv:Body id=\"_0\">\n<ns2:PreapprovalRequest xmlns:ns2=\"http://svcs.paypal.com/types/ap\">\n<requestEnvelope>\n<errorLanguage>" + language + "</errorLanguage>\n</requestEnvelope>\n<cancelUrl>https://www.paypal.com</cancelUrl>\n<currencyCode>" + str + "</currencyCode>\n<endingDate>" + str4 + "</endingDate>\n<maxTotalAmountOfAllPayments>" + str8 + "</maxTotalAmountOfAllPayments>\n<returnUrl>https://www.paypal.com</returnUrl>\n<startingDate>" + ((String) hashtable.get("StartingDate")) + "</startingDate>\n";
        if (eVar != null) {
        }
        String str12 = (str2 == null || str2.length() <= 0) ? str11 : str11 + "<dateOfMonth>" + str2 + "</dateOfMonth>\n";
        if (str3 != null && str3.length() > 0) {
            str12 = str12 + "<dayOfWeek>" + str3 + "</dayOfWeek>\n";
        }
        if (strB != null && strB.length() > 0) {
            str12 = str12 + "<ipnNotificationUrl>" + b.b(strB) + "</ipnNotificationUrl>\n";
        }
        if (str5 != null && str5.length() > 0) {
            str12 = str12 + "<maxAmountPerPayment>" + str5 + "</maxAmountPerPayment>\n";
        }
        if (str6 != null && str6.length() > 0) {
            str12 = str12 + "<maxNumberOfPayments>" + str6 + "</maxNumberOfPayments>\n";
        }
        if (str7 != null && str7.length() > 0) {
            str12 = str12 + "<maxNumberOfPaymentsPerPeriod>" + str7 + "</maxNumberOfPaymentsPerPeriod>\n";
        }
        if (strB2 != null && strB2.length() > 0) {
            str12 = str12 + "<memo>" + b.b(strB2) + "</memo>\n";
        }
        if (str9 != null && str9.length() > 0) {
            str12 = str12 + "<paymentPeriod>" + str9 + "</paymentPeriod>\n";
        }
        if (str10 != null && str10.length() > 0) {
            str12 = str12 + "<pinType>" + str10 + "</pinType>\n";
        }
        if (strB3 != null && strB3.length() > 0) {
            str12 = str12 + "<senderEmail>" + b.b(strB3) + "</senderEmail>\n";
        }
        return str12 + "</ns2:PreapprovalRequest></soapenv:Body>\n</soapenv:Envelope>";
    }

    private static void b(StringBuilder sb, String str, String str2) {
        if (str2 != null) {
            a(sb, str, str2);
        }
    }

    public static boolean b(String str, Hashtable<String, Object> hashtable) {
        try {
            Document document = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(str.getBytes("UTF-8")));
            NodeList elementsByTagName = document.getElementsByTagName("responseEnvelope");
            if (elementsByTagName.getLength() == 0) {
                return false;
            }
            Element element = (Element) elementsByTagName.item(0);
            NodeList elementsByTagName2 = element.getElementsByTagName("timestamp");
            if (elementsByTagName2.getLength() == 0) {
                return false;
            }
            hashtable.put("TimeStamp", a(((Element) elementsByTagName2.item(0)).getChildNodes()));
            NodeList elementsByTagName3 = element.getElementsByTagName("ack");
            if (elementsByTagName3.getLength() == 0) {
                return false;
            }
            hashtable.put("Ack", a(((Element) elementsByTagName3.item(0)).getChildNodes()));
            NodeList elementsByTagName4 = element.getElementsByTagName("correlationId");
            if (elementsByTagName4.getLength() == 0) {
                return false;
            }
            hashtable.put("CorrelationId", a(((Element) elementsByTagName4.item(0)).getChildNodes()));
            NodeList elementsByTagName5 = element.getElementsByTagName("build");
            if (elementsByTagName5.getLength() == 0) {
                return false;
            }
            hashtable.put("Build", a(((Element) elementsByTagName5.item(0)).getChildNodes()));
            NodeList elementsByTagName6 = document.getElementsByTagName("preapprovalKey");
            if (elementsByTagName6.getLength() == 0) {
                return false;
            }
            hashtable.put("PreapprovalKey", a(((Element) elementsByTagName6.item(0)).getChildNodes()));
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static boolean b(Document document) throws f {
        NodeList elementsByTagName = document.getElementsByTagName("securityDetails");
        if (elementsByTagName.getLength() != 1) {
            throw new f("");
        }
        a(elementsByTagName.item(0));
        return true;
    }

    public static int c(Document document) {
        try {
            NodeList elementsByTagName = document.getElementsByTagName("ErrorCode");
            if ((elementsByTagName == null || elementsByTagName.getLength() == 0) && ((elementsByTagName = document.getElementsByTagName("errorId")) == null || elementsByTagName.getLength() == 0)) {
                return 200;
            }
            return Integer.parseInt(elementsByTagName.item(0).getChildNodes().item(0).getNodeValue());
        } catch (Exception e) {
            e.printStackTrace();
            return 10004;
        }
    }

    public static String c() {
        StringBuilder sb = new StringBuilder();
        sb.append("<soapenv:Envelope xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\"").append(" xmlns:pt=\"http://svcs.paypal.com/mobile/adapter/types/pt\">").append("<soapenv:Header/>").append("<soapenv:Body>").append("<pt:RemoveDeviceAuthorizationRequest>");
        a(sb, "deviceReferenceToken", d("DeviceReferenceToken"));
        sb.append("<securityDetails>");
        a(sb, "applicationNonce", e());
        a(sb, "deviceNonce", d());
        sb.append("</securityDetails>").append("</pt:RemoveDeviceAuthorizationRequest>").append("</soapenv:Body>").append("</soapenv:Envelope>");
        return sb.toString();
    }

    public static String c(String str) {
        StringBuilder sb = new StringBuilder();
        sb.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>").append("<soap:Envelope ").append("xmlns:soap=\"http://schemas.xmlsoap.org/soap/envelope/\" ").append("xmlns:xsl=\"http://www.w3.org/1999/XSL/Transform\" ").append("xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" ").append("xmlns:xsd=\"http://www.w3.org/2001/XMLSchema\" ").append("xmlns:GMAdapter=\"http://svcs.paypal.com/mobile/adapter/types/pt\" ").append("xmlns:tns1=\"http://svcs.paypal.com/types/common\" ").append("xmlns:jaxb=\"http://java.sun.com/xml/ns/jaxb\" ").append("xmlns:annox=\"http://annox.dev.java.net\" ").append("xmlns:ov=\"http://annox.dev.java.net/net.sf.oval.constraint\" ").append("xsl:version=\"1.0\">").append("<soap:Body>").append("<GMAdapter:DeviceAuthenticationRequest>");
        a(sb, ServerProtocol.FALLBACK_DIALOG_PARAM_VERSION, "1.0");
        a(sb, "paypalAppId", b.b(PayPal.getInstance().getAppID()));
        a(sb, "mplVersion", PayPal.getVersionWithoutBuild());
        if (str.length() > 0) {
            sb.append(str);
        }
        a(sb, "deviceReferenceToken", d("DeviceReferenceToken"));
        sb.append("<securityDetails>");
        a(sb, "applicationNonce", e());
        a(sb, "deviceNonce", d());
        sb.append("</securityDetails>");
        sb.append("</GMAdapter:DeviceAuthenticationRequest>");
        sb.append("</soap:Body>");
        sb.append("</soap:Envelope>");
        return sb.toString();
    }

    public static String c(Hashtable<String, Object> hashtable) {
        String language = PayPalActivity._paypal.getLanguage();
        String strB = b.b((String) hashtable.get("PreapprovalKey"));
        String str = (String) hashtable.get("Pin");
        String str2 = "<soapenv:Envelope xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\">\n<soapenv:Body id=\"_0\">\n<ns2:ConfirmPreapprovalRequest xmlns:ns2=\"http://svcs.paypal.com/types/ap\">\n<requestEnvelope>\n<errorLanguage>" + language + "</errorLanguage>\n</requestEnvelope>\n<preapprovalKey>" + strB + "</preapprovalKey>\n";
        return (str != null ? str2 + "<pin>" + str + "</pin>\n" : str2) + "</ns2:ConfirmPreapprovalRequest></soapenv:Body>\n</soapenv:Envelope>";
    }

    public static boolean c(String str, Hashtable<String, Object> hashtable) {
        try {
            Document document = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(str.getBytes("UTF-8")));
            PayPal payPal = PayPal.getInstance();
            PayPalPreapproval preapproval = payPal.getPreapproval();
            NodeList elementsByTagName = document.getElementsByTagName("responseEnvelope");
            if (elementsByTagName.getLength() == 0) {
                return false;
            }
            Element element = (Element) elementsByTagName.item(0);
            NodeList elementsByTagName2 = element.getElementsByTagName("timestamp");
            if (elementsByTagName2.getLength() == 0) {
                return false;
            }
            hashtable.put("TimeStamp", a(((Element) elementsByTagName2.item(0)).getChildNodes()));
            NodeList elementsByTagName3 = element.getElementsByTagName("ack");
            if (elementsByTagName3.getLength() == 0) {
                return false;
            }
            hashtable.put("Ack", a(((Element) elementsByTagName3.item(0)).getChildNodes()));
            NodeList elementsByTagName4 = element.getElementsByTagName("correlationId");
            if (elementsByTagName4.getLength() == 0) {
                return false;
            }
            hashtable.put("CorrelationId", a(((Element) elementsByTagName4.item(0)).getChildNodes()));
            NodeList elementsByTagName5 = element.getElementsByTagName("build");
            if (elementsByTagName5.getLength() == 0) {
                return false;
            }
            hashtable.put("Build", a(((Element) elementsByTagName5.item(0)).getChildNodes()));
            NodeList elementsByTagName6 = document.getElementsByTagName("approved");
            if (elementsByTagName6.getLength() == 0) {
                return false;
            }
            String strA = a(((Element) elementsByTagName6.item(0)).getChildNodes());
            preapproval.setIsApproved(strA.equals("true"));
            hashtable.put("Approved", strA);
            NodeList elementsByTagName7 = document.getElementsByTagName("cancelUrl");
            if (elementsByTagName7.getLength() == 0) {
                return false;
            }
            String strA2 = a(((Element) elementsByTagName7.item(0)).getChildNodes());
            payPal.setCancelUrl(strA2);
            hashtable.put("CancelUrl", strA2);
            NodeList elementsByTagName8 = document.getElementsByTagName("currencyCode");
            if (elementsByTagName8.getLength() == 0) {
                return false;
            }
            String strA3 = a(((Element) elementsByTagName8.item(0)).getChildNodes());
            preapproval.setCurrencyType(strA3);
            hashtable.put("CurrencyCode", strA3);
            NodeList elementsByTagName9 = document.getElementsByTagName("dateOfMonth");
            if (elementsByTagName9.getLength() > 0) {
                String strA4 = a(((Element) elementsByTagName9.item(0)).getChildNodes());
                preapproval.setDayOfMonth(Integer.parseInt(strA4));
                hashtable.put("DateOfMonth", strA4);
            }
            NodeList elementsByTagName10 = document.getElementsByTagName("dayOfWeek");
            if (elementsByTagName10.getLength() > 0) {
                String strA5 = a(((Element) elementsByTagName10.item(0)).getChildNodes());
                preapproval.setDayOfWeek(preapproval.getDayOfWeekInt(strA5));
                hashtable.put("DayOfWeek", strA5);
            }
            NodeList elementsByTagName11 = document.getElementsByTagName("endingDate");
            if (elementsByTagName11.getLength() > 0) {
                String strA6 = a(((Element) elementsByTagName11.item(0)).getChildNodes());
                preapproval.setEndDate(strA6);
                hashtable.put("EndingDate", strA6);
            }
            NodeList elementsByTagName12 = document.getElementsByTagName("ipnNotificationUrl");
            if (elementsByTagName12.getLength() > 0) {
                String strA7 = a(((Element) elementsByTagName12.item(0)).getChildNodes());
                preapproval.setIpnUrl(strA7);
                hashtable.put("IpnNotificationUrl", strA7);
            }
            NodeList elementsByTagName13 = document.getElementsByTagName("maxAmountPerPayment");
            if (elementsByTagName13.getLength() > 0) {
                String strA8 = a(((Element) elementsByTagName13.item(0)).getChildNodes());
                preapproval.setMaxAmountPerPayment(new BigDecimal(strA8));
                hashtable.put("MaxAmountPerPayment", strA8);
            }
            NodeList elementsByTagName14 = document.getElementsByTagName("maxNumberOfPayments");
            if (elementsByTagName14.getLength() > 0) {
                String strA9 = a(((Element) elementsByTagName14.item(0)).getChildNodes());
                preapproval.setMaxNumberOfPayments(Integer.parseInt(strA9));
                hashtable.put("MaxNumberOfPayments", strA9);
            }
            NodeList elementsByTagName15 = document.getElementsByTagName("maxNumberOfPaymentsPerPeriod");
            if (elementsByTagName15.getLength() > 0) {
                String strA10 = a(((Element) elementsByTagName15.item(0)).getChildNodes());
                preapproval.setMaxNumberOfPaymentsPerPeriod(Integer.parseInt(strA10));
                hashtable.put("MaxNumberOfPaymentsPerPeriod", strA10);
            }
            NodeList elementsByTagName16 = document.getElementsByTagName("maxTotalAmountOfAllPayments");
            if (elementsByTagName16.getLength() == 0) {
                return false;
            }
            String strA11 = a(((Element) elementsByTagName16.item(0)).getChildNodes());
            preapproval.setMaxTotalAmountOfAllPayments(new BigDecimal(strA11));
            hashtable.put("MaxTotalAmountOfAllPayments", strA11);
            NodeList elementsByTagName17 = document.getElementsByTagName("memo");
            if (elementsByTagName17.getLength() > 0) {
                String strA12 = a(((Element) elementsByTagName17.item(0)).getChildNodes());
                preapproval.setMemo(strA12);
                hashtable.put("Memo", strA12);
            }
            NodeList elementsByTagName18 = document.getElementsByTagName("paymentPeriod");
            if (elementsByTagName18.getLength() > 0) {
                String strA13 = a(((Element) elementsByTagName18.item(0)).getChildNodes());
                preapproval.setPaymentPeriod(preapproval.getPaymentPeriodInt(strA13));
                hashtable.put("PaymentPeriod", strA13);
            }
            NodeList elementsByTagName19 = document.getElementsByTagName("pinType");
            if (elementsByTagName19.getLength() > 0) {
                String strA14 = a(((Element) elementsByTagName19.item(0)).getChildNodes());
                preapproval.setPinRequired(strA14.equals("REQUIRED"));
                hashtable.put("PinType", strA14);
            }
            NodeList elementsByTagName20 = document.getElementsByTagName("returnUrl");
            if (elementsByTagName20.getLength() == 0) {
                return false;
            }
            String strA15 = a(((Element) elementsByTagName20.item(0)).getChildNodes());
            payPal.setReturnUrl(strA15);
            hashtable.put("ReturnUrl", strA15);
            NodeList elementsByTagName21 = document.getElementsByTagName("senderEmail");
            if (elementsByTagName21.getLength() > 0) {
                hashtable.put("SenderEmail", a(((Element) elementsByTagName21.item(0)).getChildNodes()));
            }
            NodeList elementsByTagName22 = document.getElementsByTagName("startingDate");
            if (elementsByTagName22.getLength() == 0) {
                return false;
            }
            String strA16 = a(((Element) elementsByTagName22.item(0)).getChildNodes());
            preapproval.setStartDate(strA16);
            hashtable.put("StartingDate", strA16);
            hashtable.put("PreapprovalDetails", preapproval);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private static String d() {
        String strD = d("DeviceNonce");
        return strD.length() > 0 ? strD : "None";
    }

    private static String d(String str) {
        String str2;
        try {
            FileInputStream fileInputStreamOpenFileInput = PayPal.getInstance().getParentContext().openFileInput(str);
            byte[] bArr = new byte[fileInputStreamOpenFileInput.available()];
            fileInputStreamOpenFileInput.read(bArr);
            fileInputStreamOpenFileInput.close();
            str2 = new String(bArr);
        } catch (Exception e) {
            str2 = null;
        }
        return str2 == null ? "" : str2;
    }

    public static String d(Hashtable<String, Object> hashtable) {
        String language = PayPalActivity._paypal.getLanguage();
        String strB = b.b((String) hashtable.get("PreapprovalKey"));
        String strB2 = b.b((String) hashtable.get("GetBillingAddress"));
        String str = "<soapenv:Envelope xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\">\n<soapenv:Body id=\"_0\">\n<ns2:PreapprovalDetailsRequest xmlns:ns2=\"http://svcs.paypal.com/types/ap\">\n<requestEnvelope>\n<errorLanguage>" + language + "</errorLanguage>\n</requestEnvelope>\n<preapprovalKey>" + strB + "</preapprovalKey>\n";
        if (strB2 != null) {
            str = str + "<getBillingAddress>" + strB2 + "</getBillingAddress>\n";
        }
        return str + "</ns2:PreapprovalDetailsRequest></soapenv:Body>\n</soapenv:Envelope>";
    }

    public static boolean d(String str, Hashtable<String, Object> hashtable) {
        try {
            NodeList elementsByTagName = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(str.getBytes("UTF-8"))).getElementsByTagName("responseEnvelope");
            if (elementsByTagName.getLength() == 0) {
                return false;
            }
            Element element = (Element) elementsByTagName.item(0);
            NodeList elementsByTagName2 = element.getElementsByTagName("timestamp");
            if (elementsByTagName2.getLength() == 0) {
                return false;
            }
            hashtable.put("TimeStamp", a(((Element) elementsByTagName2.item(0)).getChildNodes()));
            NodeList elementsByTagName3 = element.getElementsByTagName("ack");
            if (elementsByTagName3.getLength() == 0) {
                return false;
            }
            hashtable.put("Ack", a(((Element) elementsByTagName3.item(0)).getChildNodes()));
            NodeList elementsByTagName4 = element.getElementsByTagName("correlationId");
            if (elementsByTagName4.getLength() == 0) {
                return false;
            }
            hashtable.put("CorrelationId", a(((Element) elementsByTagName4.item(0)).getChildNodes()));
            NodeList elementsByTagName5 = element.getElementsByTagName("build");
            if (elementsByTagName5.getLength() == 0) {
                return false;
            }
            hashtable.put("Build", a(((Element) elementsByTagName5.item(0)).getChildNodes()));
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private static String e() {
        String strD = d("AppNonce");
        return strD.length() > 0 ? strD : "None";
    }

    private static String e(String str) throws n {
        Assert.assertTrue("phone number must have +, country dialing code, phone number", str.indexOf("+") == 0);
        for (int i = 0; i < a.length; i++) {
            if (str.indexOf(a[i]) >= 0) {
                return str.replace(a[i], "");
            }
        }
        throw new n("unusable phone number " + str);
    }

    public static String e(Hashtable hashtable) {
        return "<soapenv:Envelope xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\">\n<soapenv:Body id=\"_0\">\n<ns2:GetFundingPlansRequest xmlns:ns2=\"http://svcs.paypal.com/types/ap\">\n<payKey>" + b.b((String) hashtable.get("PayKey")) + "</payKey>\n<requestEnvelope>\n<errorLanguage>" + PayPalActivity._paypal.getLanguage() + "</errorLanguage>\n</requestEnvelope>\n</ns2:GetFundingPlansRequest></soapenv:Body>\n</soapenv:Envelope>";
    }

    public static boolean e(String str, Hashtable<String, Object> hashtable) {
        try {
            Document document = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(str.getBytes("UTF-8")));
            NodeList elementsByTagName = document.getElementsByTagName("responseEnvelope");
            if (elementsByTagName.getLength() == 0) {
                return false;
            }
            Element element = (Element) elementsByTagName.item(0);
            NodeList elementsByTagName2 = element.getElementsByTagName("timestamp");
            if (elementsByTagName2.getLength() == 0) {
                return false;
            }
            hashtable.put("TimeStamp", a(((Element) elementsByTagName2.item(0)).getChildNodes()));
            NodeList elementsByTagName3 = element.getElementsByTagName("ack");
            if (elementsByTagName3.getLength() == 0) {
                return false;
            }
            hashtable.put("Ack", a(((Element) elementsByTagName3.item(0)).getChildNodes()));
            NodeList elementsByTagName4 = element.getElementsByTagName("correlationId");
            if (elementsByTagName4.getLength() == 0) {
                return false;
            }
            hashtable.put("CorrelationId", a(((Element) elementsByTagName4.item(0)).getChildNodes()));
            NodeList elementsByTagName5 = element.getElementsByTagName("build");
            if (elementsByTagName5.getLength() == 0) {
                return false;
            }
            hashtable.put("Build", a(((Element) elementsByTagName5.item(0)).getChildNodes()));
            Vector vector = new Vector();
            NodeList elementsByTagName6 = document.getElementsByTagName("fundingPlan");
            for (int i = 0; i < elementsByTagName6.getLength(); i++) {
                vector.add(com.paypal.android.a.a.c.a((Element) elementsByTagName6.item(i)));
            }
            hashtable.put("FundingPlans", vector);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private static String f(String str) throws n {
        Assert.assertTrue("phone number must have +, country dialing code, phone number", str.indexOf("+") == 0);
        for (int i = 0; i < a.length; i++) {
            if (str.indexOf(a[i]) >= 0) {
                return a[i].substring(1);
            }
        }
        throw new n("unusable phone number " + str);
    }

    public static String f(Hashtable<String, Object> hashtable) throws n {
        BigDecimal bigDecimalAdd;
        String str;
        String str2 = (String) hashtable.get("PaymentCurrencyID");
        String language = PayPalActivity._paypal.getLanguage();
        String str3 = (String) hashtable.get("TrackingId");
        String str4 = (String) hashtable.get("ReverseAllParallelPaymentsOnError");
        String str5 = str4 == null ? "true" : str4;
        String str6 = (String) hashtable.get("Pin");
        String strB = b.b((String) hashtable.get("IpnNotificationUrl"));
        String str7 = (String) hashtable.get("FeesPayer");
        String str8 = (String) hashtable.get("FundingType");
        String strB2 = b.b((String) hashtable.get("Memo"));
        com.paypal.android.a.a.e eVar = (com.paypal.android.a.a.e) hashtable.get("ClientDetails");
        ArrayList arrayList = (ArrayList) hashtable.get("Receivers");
        if (arrayList == null) {
            return null;
        }
        String str9 = "<soapenv:Envelope xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\"><soapenv:Body>\n<ns2:Pay xmlns:ns2=\"http://svcs.paypal.com/services\">\n<requestEnvelope>\n<errorLanguage>" + language + "</errorLanguage>\n</requestEnvelope>\n<sender>\n<useCredentials>true</useCredentials>\n</sender>\n<actionType>" + ((String) hashtable.get("ActionType")) + "</actionType>\n<cancelUrl>https://www.paypal.com</cancelUrl>\n<returnUrl>https://www.paypal.com</returnUrl>\n<currencyCode>" + str2 + "</currencyCode>\n<receiverList>\n";
        int i = 0;
        String str10 = str9;
        while (true) {
            int i2 = i;
            if (i2 >= arrayList.size()) {
                String str11 = str10 + "</receiverList>\n";
                if (str3 != null && str3.length() > 0) {
                    str11 = str11 + "<trackingId>" + b.b(str3) + "</trackingId>\n";
                }
                if (str5 != null && str5.length() > 0) {
                    str11 = str11 + "<reverseAllParallelPaymentsOnError>" + str5 + "</reverseAllParallelPaymentsOnError>\n";
                }
                if (str6 != null && str6.length() > 0) {
                    str11 = str11 + "<pin>" + str6 + "</pin>\n";
                }
                if (strB != null && strB.length() > 0) {
                    str11 = str11 + "<ipnNotificationUrl>" + b.b(strB) + "</ipnNotificationUrl>\n";
                }
                if (str7 != null && str7.length() > 0) {
                    str11 = str11 + "<feesPayer>" + str7 + "</feesPayer>\n";
                }
                if (str8 != null && str8.length() > 0) {
                    str11 = str11 + "<fundingConstraint>\n<allowedFundingType>\n<fundingTypeInfo>\n<fundingType>" + str8 + "</fundingType>\n</fundingTypeInfo>\n</allowedFundingType>\n</fundingConstraint>\n";
                }
                if (eVar != null) {
                }
                if (strB2 != null && strB2.length() > 0) {
                    str11 = str11 + "<memo>" + b.b(strB2) + "</memo>\n";
                }
                String str12 = str11 + "</ns2:Pay></soapenv:Body>\n</soapenv:Envelope>";
                try {
                    str12.getBytes(Charset.forName("UTF-8").name());
                    return str12;
                } catch (UnsupportedEncodingException e) {
                    PayPal.loge("XMLBuilder", "Exception " + e.getMessage());
                    return str12;
                } catch (IllegalCharsetNameException e2) {
                    PayPal.loge("XMLBuilder", "Exception " + e2.getMessage());
                    return str12;
                } catch (UnsupportedCharsetException e3) {
                    PayPal.loge("XMLBuilder", "Exception " + e3.getMessage());
                    return str12;
                }
            }
            BigDecimal subtotal = ((PayPalReceiverDetails) arrayList.get(i2)).getSubtotal();
            if (((PayPalReceiverDetails) arrayList.get(i2)).getInvoiceData() != null) {
                BigDecimal shipping = ((PayPalReceiverDetails) arrayList.get(i2)).getInvoiceData().getShipping();
                BigDecimal tax = ((PayPalReceiverDetails) arrayList.get(i2)).getInvoiceData().getTax();
                BigDecimal bigDecimalAdd2 = shipping != null ? subtotal.add(shipping) : subtotal;
                bigDecimalAdd = tax != null ? bigDecimalAdd2.add(tax) : bigDecimalAdd2;
            } else {
                bigDecimalAdd = subtotal;
            }
            bigDecimalAdd.setScale(2, 4);
            subtotal.setScale(2, 4);
            int paymentType = ((PayPalReceiverDetails) arrayList.get(i2)).getPaymentType();
            int paymentSubtype = ((PayPalReceiverDetails) arrayList.get(i2)).getPaymentSubtype();
            boolean isPrimary = ((PayPalReceiverDetails) arrayList.get(i2)).getIsPrimary();
            String str13 = (str10 + "<receiver>\n") + "<amount>" + bigDecimalAdd.toString() + "</amount>\n";
            String recipient = ((PayPalReceiverDetails) arrayList.get(i2)).getRecipient();
            if (recipient == null || recipient.length() <= 0) {
                return null;
            }
            if (((PayPalReceiverDetails) arrayList.get(i2)).isEmailRecipient()) {
                str = str13 + "<email>" + b.b(recipient) + "</email>\n";
            } else {
                if (!((PayPalReceiverDetails) arrayList.get(i2)).isPhoneRecipient()) {
                    return null;
                }
                String str14 = str13 + "<phone>\n";
                String strF = f(recipient);
                if (strF == null || strF.length() == 0) {
                    strF = b.m();
                }
                str = ((str14 + "<countryCode>" + strF + "</countryCode>") + "<phoneNumber>" + e(recipient) + "</phoneNumber>") + "</phone>\n";
            }
            if (paymentType != 3) {
                str = str + "<paymentType>" + PayPal.getPayType(paymentType) + "</paymentType>\n";
            }
            if (paymentSubtype != 22) {
                str = str + "<paymentSubtype>" + PayPal.getPaySubtype(paymentSubtype) + "</paymentSubtype>\n";
            }
            if (isPrimary) {
                str = str + "<primary>" + isPrimary + "</primary>\n";
            }
            str10 = str + "</receiver>\n";
            i = i2 + 1;
        }
    }

    public static boolean f(String str, Hashtable<String, Object> hashtable) {
        try {
            NodeList elementsByTagName = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(str.getBytes("UTF-8"))).getElementsByTagName("MEPRemoveDeviceAuthorizationResponseType");
            for (int i = 0; i < elementsByTagName.getLength(); i++) {
                NodeList childNodes = elementsByTagName.item(i).getChildNodes();
                for (int i2 = 0; i2 < childNodes.getLength(); i2++) {
                    Node nodeItem = childNodes.item(i2);
                    String nodeName = nodeItem.getNodeName();
                    if (nodeName.compareTo("DeviceReferenceToken") == 0) {
                        a(hashtable, nodeItem, nodeName);
                    }
                }
            }
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public static String g(Hashtable<String, Object> hashtable) throws n {
        String str;
        String str2;
        String str3 = (String) hashtable.get("PayKey");
        String language = PayPalActivity._paypal.getLanguage();
        com.paypal.android.a.a.b bVar = (com.paypal.android.a.a.b) hashtable.get("DisplayOptions");
        com.paypal.android.a.a.d dVar = (com.paypal.android.a.a.d) hashtable.get("InstitutionCustomer");
        String str4 = (String) hashtable.get("ShippingAddressId");
        com.paypal.android.a.a.i iVar = (com.paypal.android.a.a.i) hashtable.get("SenderOptions");
        ArrayList arrayList = (ArrayList) hashtable.get("Receivers");
        String str5 = "<soapenv:Envelope xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\">\n<soapenv:Body id=\"_0\">\n<ns2:SetPaymentOptionsRequest xmlns:ns2=\"http://svcs.paypal.com/types/ap\">\n<payKey>" + b.b(str3) + "</payKey>\n<requestEnvelope>\n<errorLanguage>" + language + "</errorLanguage>\n</requestEnvelope>\n";
        if (bVar != null) {
        }
        if (dVar != null) {
        }
        if (str4 != null) {
            str5 = str5 + "<shippingAddressId>" + b.b(str4) + "</shippingAddressId>\n";
        }
        if (iVar != null) {
            str5 = str5 + "<senderOptions>\n<sharePhoneNumber>false</sharePhoneNumber>\n<shareAddress>false</shareAddress>\n<requireShippingAddressSelection>false</requireShippingAddressSelection>\n</senderOptions>\n";
        }
        if (arrayList != null) {
            int i = 0;
            str = str5;
            while (i < arrayList.size()) {
                PayPalReceiverDetails payPalReceiverDetails = (PayPalReceiverDetails) arrayList.get(i);
                String str6 = str + "<receiverOptions>\n";
                if (payPalReceiverDetails.getDescription() != null && payPalReceiverDetails.getDescription().length() > 0) {
                    str6 = str6 + "<description>" + b.b(payPalReceiverDetails.getDescription()) + "</description>\n";
                }
                if (payPalReceiverDetails.getCustomID() != null && payPalReceiverDetails.getCustomID().length() > 0) {
                    str6 = str6 + "<customId>" + b.b(payPalReceiverDetails.getCustomID()) + "</customId>\n";
                }
                if (payPalReceiverDetails.getInvoiceData() != null) {
                    String str7 = str6 + "<invoiceData>\n";
                    for (int i2 = 0; i2 < payPalReceiverDetails.getInvoiceData().getInvoiceItems().size(); i2++) {
                        PayPalInvoiceItem payPalInvoiceItem = payPalReceiverDetails.getInvoiceData().getInvoiceItems().get(i2);
                        String str8 = str7 + "<item>\n";
                        if (payPalInvoiceItem.getName() != null && payPalInvoiceItem.getName().length() > 0) {
                            str8 = str8 + "<name>" + b.b(payPalInvoiceItem.getName()) + "</name>\n";
                        }
                        if (payPalInvoiceItem.getID() != null && payPalInvoiceItem.getID().length() > 0) {
                            str8 = str8 + "<identifier>" + b.b(payPalInvoiceItem.getID()) + "</identifier>\n";
                        }
                        if (payPalInvoiceItem.getTotalPrice() != null && payPalInvoiceItem.getTotalPrice().toString().length() > 0) {
                            str8 = str8 + "<price>" + b.b(payPalInvoiceItem.getTotalPrice().toString()) + "</price>\n";
                        }
                        if (payPalInvoiceItem.getUnitPrice() != null && payPalInvoiceItem.getUnitPrice().toString().length() > 0) {
                            str8 = str8 + "<itemPrice>" + b.b(payPalInvoiceItem.getUnitPrice().toString()) + "</itemPrice>\n";
                        }
                        if (payPalInvoiceItem.getQuantity() > 0) {
                            str8 = str8 + "<itemCount>" + b.b("" + payPalInvoiceItem.getQuantity()) + "</itemCount>\n";
                        }
                        str7 = str8 + "</item>\n";
                    }
                    if (payPalReceiverDetails.getInvoiceData().getTax() != null && payPalReceiverDetails.getInvoiceData().getTax().compareTo(BigDecimal.ZERO) > 0) {
                        str7 = str7 + "<totalTax>" + b.b(payPalReceiverDetails.getInvoiceData().getTax().toString()) + "</totalTax>\n";
                    }
                    if (payPalReceiverDetails.getInvoiceData().getShipping() != null && payPalReceiverDetails.getInvoiceData().getShipping().compareTo(BigDecimal.ZERO) > 0) {
                        str7 = str7 + "<totalShipping>" + b.b(payPalReceiverDetails.getInvoiceData().getShipping().toString()) + "</totalShipping>\n";
                    }
                    str6 = str7 + "</invoiceData>\n";
                }
                String str9 = str6 + "<receiver>\n";
                if (payPalReceiverDetails.isEmailRecipient()) {
                    str2 = str9 + "<email>" + b.b(payPalReceiverDetails.getRecipient()) + "</email>\n";
                } else if (((PayPalReceiverDetails) arrayList.get(i)).isPhoneRecipient()) {
                    String str10 = str9 + "<phone>\n";
                    String strF = f(payPalReceiverDetails.getRecipient());
                    if (strF == null || strF.length() == 0) {
                        strF = b.m();
                    }
                    str2 = ((str10 + "<countryCode>" + strF + "</countryCode>") + "<phoneNumber>" + e(payPalReceiverDetails.getRecipient()) + "</phoneNumber>") + "</phone>\n";
                } else {
                    str2 = str9;
                }
                i++;
                str = str2 + "</receiver>\n</receiverOptions>\n";
            }
        } else {
            str = str5;
        }
        return str + "</ns2:SetPaymentOptionsRequest></soapenv:Body>\n</soapenv:Envelope>";
    }

    public static boolean g(String str, Hashtable<String, Object> hashtable) {
        try {
            Document document = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(str.getBytes("UTF-8")));
            NodeList elementsByTagName = document.getElementsByTagName("responseEnvelope");
            if (elementsByTagName.getLength() == 0) {
                return false;
            }
            Element element = (Element) elementsByTagName.item(0);
            NodeList elementsByTagName2 = element.getElementsByTagName("timestamp");
            if (elementsByTagName2.getLength() == 0) {
                return false;
            }
            hashtable.put("TimeStamp", a(((Element) elementsByTagName2.item(0)).getChildNodes()));
            NodeList elementsByTagName3 = element.getElementsByTagName("ack");
            if (elementsByTagName3.getLength() == 0) {
                return false;
            }
            hashtable.put("Ack", a(((Element) elementsByTagName3.item(0)).getChildNodes()));
            NodeList elementsByTagName4 = element.getElementsByTagName("correlationId");
            if (elementsByTagName4.getLength() == 0) {
                return false;
            }
            hashtable.put("CorrelationId", a(((Element) elementsByTagName4.item(0)).getChildNodes()));
            NodeList elementsByTagName5 = element.getElementsByTagName("build");
            if (elementsByTagName5.getLength() == 0) {
                return false;
            }
            hashtable.put("Build", a(((Element) elementsByTagName5.item(0)).getChildNodes()));
            NodeList elementsByTagName6 = document.getElementsByTagName("availableAddress");
            if (elementsByTagName6.getLength() == 0) {
                return false;
            }
            Vector vector = new Vector();
            for (int i = 0; i < elementsByTagName6.getLength(); i++) {
                com.paypal.android.a.a.h hVar = new com.paypal.android.a.a.h();
                if (hVar.a((Element) elementsByTagName6.item(i))) {
                    vector.add(hVar);
                }
            }
            hashtable.put("AvailableAddresses", vector);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static String h(Hashtable<String, Object> hashtable) {
        return "<soapenv:Envelope xmlns:soapenv=\"http://schemas.xmlsoap.org/soap/envelope/\">\n<soapenv:Body id=\"_0\">\n<ns2:GetAvailableShippingAddressesRequest xmlns:ns2=\"http://svcs.paypal.com/types/ap\">\n<key>" + b.b((String) hashtable.get("PayKey")) + "</key>\n<requestEnvelope>\n<errorLanguage>" + PayPalActivity._paypal.getLanguage() + "</errorLanguage>\n</requestEnvelope>\n</ns2:GetAvailableShippingAddressesRequest></soapenv:Body>\n</soapenv:Envelope>";
    }
}
