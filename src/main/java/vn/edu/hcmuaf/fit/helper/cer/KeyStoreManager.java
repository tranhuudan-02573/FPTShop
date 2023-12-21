package vn.edu.hcmuaf.fit.helper.cer;

import java.io.*;
import java.security.*;
import java.util.Arrays;

public class KeyStoreManager {

    public static InputStream createAndLoadKeyStore(String passKeyStore, String cn, String ou, String o, String s, String l, String c) {
        try {
            // Tạo KeyStore
            KeyStore ks = KeyStore.getInstance("pkcs12");
            char[] pwdArray = passKeyStore.toCharArray();
            ks.load(null, pwdArray);
            String command = "keytool -genkeypair -alias shopphone" + " -keyalg RSA" + " -sigalg SHA256withRSA" + " -keypass " + passKeyStore + " -keysize 2048" + " -validity 90";
            try {
                Process process = Runtime.getRuntime().exec(command);

                BufferedWriter writer = new BufferedWriter(new OutputStreamWriter(process.getOutputStream()));
                writer.write(passKeyStore);
                writer.write('\n');
                writer.write(cn);
                writer.write('\n');
                writer.write(ou);
                writer.write('\n');
                writer.write(o);
                writer.write('\n');
                writer.write(l);
                writer.write('\n');
                writer.write(s);
                writer.write('\n');
                writer.write(c);
                writer.write('\n');
                writer.write("yes");
                writer.flush();

                writer.close();

                BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
                String line;
                while ((line = reader.readLine()) != null) {
                    System.out.println(line);
                }
                reader.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            ks.store(baos, passKeyStore.toCharArray());
            return new ByteArrayInputStream(baos.toByteArray());
        } catch (Exception e) {

            return null;
        }
    }



}
