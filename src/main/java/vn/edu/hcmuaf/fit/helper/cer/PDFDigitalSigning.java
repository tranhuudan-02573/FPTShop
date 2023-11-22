package vn.edu.hcmuaf.fit.helper.cer;

import com.itextpdf.kernel.geom.Rectangle;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfReader;
import com.itextpdf.kernel.pdf.StampingProperties;
import com.itextpdf.signatures.*;
import org.bouncycastle.jce.provider.BouncyCastleProvider;

import java.io.*;
import java.security.*;
import java.security.cert.Certificate;
import java.security.cert.CertificateException;
import java.util.List;

public class PDFDigitalSigning {
    public static final String KEYSTORE = "newKeyStoreFileName.jks";
    public static final char[] PASSWORD = "password".toCharArray();
    public static final String SRC = "test.pdf";
    public static final String DEST = "test-signed.pdf";

    public PDFDigitalSigning() {
        BouncyCastleProvider provider = new BouncyCastleProvider();
        Security.addProvider(provider);
    }

    public void createKeyStoreFile(String password, String keyStorePath) {
        KeyStore ks;
        try {
            ks = KeyStore.getInstance("pkcs12");
            char[] pwdArray = password.toCharArray();
            ks.load(null, pwdArray);
            try (FileOutputStream fos = new FileOutputStream(keyStorePath)) {
                ks.store(fos, pwdArray);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

    public void loadEntriesToKeyStoreFile(String keyStoreFileName, String pwKeyStore, String urFullname, String orgUnit, String orgName, String city, String state, String countryCode) {
        String command = "keytool -genkeypair -alias shopphone -keyalg RSA -keystore " + keyStoreFileName;

        try {
            Process process = Runtime.getRuntime().exec(command);

            BufferedWriter writer = new BufferedWriter(new OutputStreamWriter(process.getOutputStream()));
            writer.write(pwKeyStore);
            writer.write('\n');
            writer.write(urFullname);
            writer.write('\n');
            writer.write(orgUnit);
            writer.write('\n');
            writer.write(orgName);
            writer.write('\n');
            writer.write(city);
            writer.write('\n');
            writer.write(state);
            writer.write('\n');
            writer.write(countryCode);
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
    }

    public boolean signBill(String billPath, String keyStorePassword, String keyStorePath) {
        try {
            String billSignedPath;
            BouncyCastleProvider provider = new BouncyCastleProvider();
            Security.addProvider(provider);
            KeyStore ks = KeyStore.getInstance(KeyStore.getDefaultType());
            char[] keystorePassArr = keyStorePassword.toCharArray();
            ks.load(new FileInputStream(keyStorePath), keystorePassArr);
            String alias = ks.aliases().nextElement();
            char[] privateKeyPassArr = keyStorePassword.toCharArray();
            PrivateKey pk = (PrivateKey) ks.getKey(alias, privateKeyPassArr);
            Certificate[] chain = ks.getCertificateChain(alias);
            billSignedPath = billPath.substring(0, billPath.length() - 4) + "-signed.pdf";
            sign(billPath, String.format(billSignedPath, 1), chain, pk, DigestAlgorithms.SHA256, provider.getName(), PdfSigner.CryptoStandard.CMS, "Bill Digital Signature", "Hochiminh City");
        } catch (Exception e) {
            return false;
        }
        return true;

    }

    public void sign(String src, String dest, Certificate[] chain, PrivateKey pk, String digestAlgorithm, String provider, PdfSigner.CryptoStandard subfilter, String reason, String location) throws GeneralSecurityException, IOException {
        IExternalDigest digest = new BouncyCastleDigest();
        // Creating the reader and the stamper
        PdfReader reader = new PdfReader(src);
        FileOutputStream os = new FileOutputStream(dest, true);
        PdfSigner signer = new PdfSigner(reader, os, new StampingProperties());

        //appearance
        createSignApperience(signer);

        IExternalSignature signature = new PrivateKeySignature(pk, digestAlgorithm, provider);
        signer.signDetached(digest, signature, chain, null, null, null, 0, PdfSigner.CryptoStandard.CMS);
        os.close();
        reader.close();

    }

    private void createSignApperience(PdfSigner signer) {
        Rectangle rect = new Rectangle(36, 250, 200, 100);
        PdfSignatureAppearance appearance = signer.getSignatureAppearance();
        appearance.setReason("Bill Digital Signature").setLocation("Hochiminh City")

                // Specify if the appearance before field is signed will be used
                // as a background for the signed field. The "false" value is the default value.
                .setReuseAppearance(false).setPageRect(rect).setPageNumber(1);
        signer.setFieldName("shopphone");
    }


    public boolean verifyPdfSignedIntegrity(String billSignedPath) throws IOException, GeneralSecurityException {
        File file = new File(billSignedPath);
        boolean isCheck = false;
        try {
            InputStream resource = new FileInputStream(file);
            PdfDocument pdfDoc = new PdfDocument(new PdfReader(resource));
            SignatureUtil signUtil = new SignatureUtil(pdfDoc);
            List<String> names = signUtil.getSignatureNames();
            for (String name : names) {
                if (signUtil.signatureCoversWholeDocument(name)) {
                    PdfPKCS7 pkcs7 = signUtil.readSignatureData(name);
                    isCheck = pkcs7.verifySignatureIntegrityAndAuthenticity();
                } else isCheck = false;
                System.out.println("===== " + name + " =====");
                System.out.println("Signature covers whole document: " + signUtil.signatureCoversWholeDocument(name));
                System.out.println("Document revision: " + signUtil.getRevision(name) + " of " + signUtil.getTotalRevisions());
                PdfPKCS7 pkcs7 = signUtil.readSignatureData(name);

                System.out.println("Subject: " + CertificateInfo.getSubjectFields(pkcs7.getSigningCertificate()));
                System.out.println("Integrity check OK? " + pkcs7.verifySignatureIntegrityAndAuthenticity());
            }
            pdfDoc.close();
            resource.close();

        } catch (GeneralSecurityException e) {
            e.printStackTrace();
            isCheck = false;
        }
        return isCheck;
    }

    public void testVerifyPdfSampleSigned() throws IOException, GeneralSecurityException {
        File file = new File("hoadonSigned.pdf");
        try {
            InputStream resource = new FileInputStream(file);
            PdfDocument pdfDoc = new PdfDocument(new PdfReader(resource));
            SignatureUtil signUtil = new SignatureUtil(pdfDoc);
            List<String> names = signUtil.getSignatureNames();
            for (String name : names) {
                System.out.println("===== " + name + " =====");
                System.out.println("Signature covers whole document: " + signUtil.signatureCoversWholeDocument(name));
                System.out.println("Document revision: " + signUtil.getRevision(name) + " of " + signUtil.getTotalRevisions());
                PdfPKCS7 pkcs7 = signUtil.readSignatureData(name);

                System.out.println("Subject: " + CertificateInfo.getSubjectFields(pkcs7.getSigningCertificate()));
                System.out.println("Integrity check OK? " + pkcs7.verifySignatureIntegrityAndAuthenticity());
            }
            pdfDoc.close();
            resource.close();
            System.out.println();
        } catch (GeneralSecurityException e) {
            e.printStackTrace();
        }
    }

    public void printPublicKeyInKeyStore() throws KeyStoreException, IOException, CertificateException, NoSuchAlgorithmException {
        KeyStore ks = KeyStore.getInstance(KeyStore.getDefaultType());
        ks.load(new FileInputStream(KEYSTORE), PASSWORD);
        String alias = (String) ks.aliases().nextElement();
//            char[] pwdArray = "password".toCharArray();
//            PrivateKey pk = (PrivateKey) ks.getKey(alias, pwdArray);
        Certificate cert = ks.getCertificate(alias);
        // Get public key
        PublicKey publicKey = cert.getPublicKey();
        System.out.println(publicKey);
    }

    //    keytool -storepasswd -keystore .\newKeyStoreFileName.jks
    public void changePasswordKeyStoreFile(String keyStoreFilePath, String oldPassword, String newPassword) {
        String command = "keytool -storepasswd -keystore " + keyStoreFilePath;

        try {
            Process process = Runtime.getRuntime().exec(command);

            BufferedWriter writer = new BufferedWriter(
                    new OutputStreamWriter(process.getOutputStream()));
            writer.write(oldPassword);
            writer.write('\n');
            writer.write(newPassword);
            writer.write('\n');
            writer.write(newPassword);
            writer.flush();

            writer.close();

            BufferedReader reader = new BufferedReader(new InputStreamReader(
                    process.getInputStream()));
            String line;
            while ((line = reader.readLine()) != null) {
                System.out.println(line);
            }
            reader.close();
        } catch (IOException e) {
            e.printStackTrace();
        }


    }


    public boolean exportCertificate(String pathKeyStore, String pathDestCSR, String passKeyStore) {
        String command = "keytool -certreq -file " + pathDestCSR + " -alias shopphone -keystore " + pathKeyStore;
        System.out.println(command);

        try {
            Process process = Runtime.getRuntime().exec(command);

            BufferedWriter writer = new BufferedWriter(new OutputStreamWriter(process.getOutputStream()));
            writer.write(passKeyStore);
            writer.write('\n');
            writer.flush();

            writer.close();

            BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
            String line;
            while ((line = reader.readLine()) != null) {
                System.out.println(line);
            }
            reader.close();
            return true;
        } catch (IOException e) {
            e.printStackTrace();
            return false;
        }
    }

    public static void main(String[] args) {
        String billPath = "hoadon.pdf";
        String password = "password";
        String billSignedPath = billPath.substring(0, billPath.length() - 4) + "-signed.pdf";
        String keyStoreFile = "keyStoreFile.jks";

        PDFDigitalSigning sign = new PDFDigitalSigning();
        sign.signBill(billPath, password, keyStoreFile);
        sign.createKeyStoreFile("password", keyStoreFile);
        sign.loadEntriesToKeyStoreFile(keyStoreFile, "password", "huudan", "VN", "NLU", "HCM", "THU DUC", "+84");
        sign.changePasswordKeyStoreFile("newKeyStoreFileName.jks", "password", "password");
        try {
            System.out.println(sign.verifyPdfSignedIntegrity(billSignedPath));
        } catch (GeneralSecurityException e) {
            e.printStackTrace();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }

    }


}
