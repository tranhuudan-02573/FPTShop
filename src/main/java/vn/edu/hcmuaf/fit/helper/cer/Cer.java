package vn.edu.hcmuaf.fit.helper.cer;

import com.itextpdf.kernel.geom.Rectangle;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfReader;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.kernel.pdf.StampingProperties;
import com.itextpdf.layout.Document;
import com.itextpdf.signatures.*;
import org.bouncycastle.jce.provider.BouncyCastleProvider;
import org.bouncycastle.x509.X509V3CertificateGenerator;

import javax.security.auth.x500.X500Principal;
import java.io.*;
import java.math.BigInteger;
import java.security.*;
import java.security.cert.Certificate;
import java.security.cert.X509Certificate;
import java.util.Arrays;
import java.util.Date;
import java.util.Enumeration;

public class Cer {
    static {
        Security.addProvider(new BouncyCastleProvider());
    }

    public static void createPdfFromInputStream(InputStream inputStream, String outputFilePath) {
        if (inputStream == null) {
            System.err.println("Input stream is null. Cannot create PDF.");
            return;
        }

        try (PdfReader pdfReader = new PdfReader(inputStream);
             PdfWriter pdfWriter = new PdfWriter(new FileOutputStream(outputFilePath));
             PdfDocument pdfDocument = new PdfDocument(pdfReader, pdfWriter);
             Document document = new Document(pdfDocument)) {
            // Perform operations on the Document here if needed
            System.out.println("PDF file created successfully.");
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static InputStream signBill(InputStream billInputStream, InputStream keyStoreInputStream, String keyStorePassword) {
        try {
            BouncyCastleProvider provider = new BouncyCastleProvider();
            Security.addProvider(provider);

            KeyStore ks = KeyStore.getInstance(KeyStore.getDefaultType());
            char[] keystorePassArr = keyStorePassword.toCharArray();
            ks.load(keyStoreInputStream, keystorePassArr);


            Enumeration<String> aliases = ks.aliases();

            String alias = aliases.nextElement();
            char[] privateKeyPassArr = keyStorePassword.toCharArray();
            PrivateKey pk = (PrivateKey) ks.getKey(alias, privateKeyPassArr);
            Certificate[] chain = ks.getCertificateChain(alias);

            if (chain == null || chain.length == 0) {
                throw new IllegalArgumentException("Certificate chain is empty or null.");
            }

            IExternalDigest digest = new BouncyCastleDigest();
            if (billInputStream.markSupported()) {
                billInputStream.reset();
            } else {
                // If mark is not supported, create a new ByteArrayInputStream
                byte[] billBytes = billInputStream.readAllBytes();
                billInputStream = new ByteArrayInputStream(billBytes);
            }
            PdfReader reader = new PdfReader(billInputStream);
            ByteArrayOutputStream signedPdfStream = new ByteArrayOutputStream();
            PdfSigner signer = new PdfSigner(reader, signedPdfStream, new StampingProperties());

            // appearance
            createSignApperience(signer);

            IExternalSignature signature = new PrivateKeySignature(pk, DigestAlgorithms.SHA256, provider.getName());
            signer.signDetached(digest, signature, chain, null, null, null, 0, PdfSigner.CryptoStandard.CMS);

            reader.close();

            return new ByteArrayInputStream(signedPdfStream.toByteArray());
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println(("Error when sign bill: " + e.getMessage()));
            return null;
        }
    }


    public static InputStream generateAndLoadKeyStore2(String password, String urFullname, String orgName, String orgUnit, String city, String state, String countryCode) {
        try {
            BouncyCastleProvider provider = new BouncyCastleProvider();
            Security.addProvider(provider);
            // Generate Key Pair
            KeyPair keyPair = generateKeyPair();
            // Create self-signed X.509 certificate
            X509Certificate[] cert = generateCertificate(keyPair, urFullname, orgUnit, orgName, city, state, countryCode);

            // Load keystore
            KeyStore ks = KeyStore.getInstance("PKCS12");
            ks.load(null, password.toCharArray());

            // Set key entry in the keystore
            ks.setKeyEntry("shopphone", keyPair.getPrivate(), password.toCharArray(), cert);

            // Save keystore to ByteArrayOutputStream
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            ks.store(baos, password.toCharArray());

            // In mảng byte của keystore (tùy chọn)
            System.out.println(Arrays.toString(baos.toByteArray()));

            // Trả về ByteArrayInputStream từ ByteArrayOutputStream
            return new ByteArrayInputStream(baos.toByteArray());
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    private static X509Certificate[] generateCertificate(KeyPair keyPair, String urFullname, String orgUnit, String orgName, String city, String state, String countryCode) throws GeneralSecurityException, IOException {
        BouncyCastleProvider provider = new BouncyCastleProvider();
        Security.addProvider(provider);
        X509V3CertificateGenerator certGen = new X509V3CertificateGenerator();
        X500Principal dnName = new X500Principal("CN=" + urFullname + ", OU=" + orgUnit + ", O=" + orgName + ", L=" + city + ", ST=" + state + ", C=" + countryCode);
        certGen.setSerialNumber(BigInteger.valueOf(System.currentTimeMillis()));
        certGen.setSubjectDN(dnName);
        certGen.setIssuerDN(dnName);
        certGen.setNotBefore(new Date(System.currentTimeMillis()));
        certGen.setNotAfter(new Date(System.currentTimeMillis() + 365 * 24 * 60 * 60 * 1000L));
        certGen.setPublicKey(keyPair.getPublic());
        certGen.setSignatureAlgorithm("SHA256withRSA");

        X509Certificate cert = certGen.generate(keyPair.getPrivate(), "BC");

        return new X509Certificate[]{cert};
    }

    private static KeyPair generateKeyPair() throws NoSuchAlgorithmException, NoSuchProviderException {
        KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("RSA");
        keyPairGenerator.initialize(2048);
        return keyPairGenerator.generateKeyPair();
    }

    private static void createSignApperience(PdfSigner signer) {
        Rectangle rect = new Rectangle(36, 250, 200, 100);
        PdfSignatureAppearance appearance = signer.getSignatureAppearance();
        appearance.setReason("Test").setLocation("Ghent")

                // Specify if the appearance before field is signed will be used
                // as a background for the signed field. The "false" value is the default value.
                .setReuseAppearance(false).setPageRect(rect).setPageNumber(1);
        signer.setFieldName("sig");
    }

}
