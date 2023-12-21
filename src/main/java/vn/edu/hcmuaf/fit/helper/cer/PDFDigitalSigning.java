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
import java.util.Enumeration;
import java.util.List;

public class PDFDigitalSigning {

    public PDFDigitalSigning() {
        BouncyCastleProvider provider = new BouncyCastleProvider();
        Security.addProvider(provider);
    }


    public InputStream sign(InputStream billPath, String keyStorePassword, InputStream keyStoreData) {
        try {
            BouncyCastleProvider provider = new BouncyCastleProvider();
            Security.addProvider(provider);

            KeyStore ks = KeyStore.getInstance("pkcs12");
            char[] keystorePassArr = keyStorePassword.toCharArray();
            ks.load(keyStoreData, keystorePassArr);

            String alias = null;
            Enumeration<String> aliases = ks.aliases();
            if (aliases.hasMoreElements()) {
                alias = aliases.nextElement();
            } else {
                return null;
            }

            char[] privateKeyPassArr = keyStorePassword.toCharArray();
            PrivateKey pk = (PrivateKey) ks.getKey(alias, privateKeyPassArr);
            Certificate[] chain = ks.getCertificateChain(alias);

            IExternalDigest digest = new BouncyCastleDigest();
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream();

            PdfReader reader = new PdfReader(billPath);
            PdfSigner signer = new PdfSigner(reader, outputStream, new StampingProperties());
            Rectangle rect = new Rectangle(36, 250, 200, 100);
            PdfSignatureAppearance appearance = signer.getSignatureAppearance();
            appearance.setReason("Bill Digital Signature").setLocation("Hochiminh City")
                    .setReuseAppearance(false).setPageRect(rect).setPageNumber(1);
            signer.setFieldName("shopphone");
            IExternalSignature signature = new PrivateKeySignature(pk, DigestAlgorithms.SHA256,
                    provider.getName());
            signer.signDetached(digest, signature, chain, null, null, null, 0,
                    PdfSigner.CryptoStandard.CMS);


            // Return the signed document as an InputStream
            return new ByteArrayInputStream(outputStream.toByteArray());

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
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

//
//    public void printPublicKeyInKeyStore() throws KeyStoreException, IOException, CertificateException, NoSuchAlgorithmException {
//        KeyStore ks = KeyStore.getInstance(KeyStore.getDefaultType());
//        ks.load(new FileInputStream(KEYSTORE), PASSWORD);
//        String alias = (String) ks.aliases().nextElement();
////            char[] pwdArray = "password".toCharArray();
////            PrivateKey pk = (PrivateKey) ks.getKey(alias, pwdArray);
//        Certificate cert = ks.getCertificate(alias);
//        // Get public key
//        PublicKey publicKey = cert.getPublicKey();
//        System.out.println(publicKey);
//    }

    //    keytool -storepasswd -keystore .\newKeyStoreFileName.jks
    public void changePasswordKeyStoreFile(String keyStoreFilePath, String oldPassword, String newPassword) {
        String command = "keytool -storepasswd -keystore " + keyStoreFilePath;

        try {
            Process process = Runtime.getRuntime().exec(command);

            BufferedWriter writer = new BufferedWriter(new OutputStreamWriter(process.getOutputStream()));
            writer.write(oldPassword);
            writer.write('\n');
            writer.write(newPassword);
            writer.write('\n');
            writer.write(newPassword);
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


}
