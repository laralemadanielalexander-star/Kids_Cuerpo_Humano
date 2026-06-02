package util;
import java.security.*;
public class Encriptador {
    public static String sha256(String t) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] b = md.digest(t.getBytes());
            StringBuilder sb = new StringBuilder();
            for(byte x:b) sb.append(String.format("%02x",x));
            return sb.toString();
        } catch(NoSuchAlgorithmException e){ throw new RuntimeException(e); }
    }
}
