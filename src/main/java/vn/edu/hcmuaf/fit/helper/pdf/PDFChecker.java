package vn.edu.hcmuaf.fit.helper.pdf;

import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfReader;
import com.itextpdf.signatures.PdfPKCS7;
import com.itextpdf.signatures.SignatureUtil;
import org.bouncycastle.asn1.x509.SubjectPublicKeyInfo;
import org.bouncycastle.openssl.PEMParser;
import org.bouncycastle.openssl.jcajce.JcaPEMKeyConverter;
import org.bouncycastle.pkcs.PKCS10CertificationRequest;
import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.cer.Certificate;

import java.io.*;
import java.security.*;
import java.security.cert.CertificateException;
import java.util.List;

public class PDFChecker {
    public static PublicKey getPublicKeyFromCertificate(Certificate certificate) throws IOException {
        try (Reader pemReader = new BufferedReader(new InputStreamReader(certificate.getData()))) {
            try (PEMParser pemParser = new PEMParser(pemReader)) {
                Object parsedObject = pemParser.readObject();

                if (parsedObject instanceof PKCS10CertificationRequest) {
                    PKCS10CertificationRequest csr = (PKCS10CertificationRequest) parsedObject;
                    SubjectPublicKeyInfo pkInfo = csr.getSubjectPublicKeyInfo();
                    JcaPEMKeyConverter converter = new JcaPEMKeyConverter();

                    return converter.getPublicKey(pkInfo);
                } else {
                    // Handle the case where parsedObject is not of type PKCS10CertificationRequest
                    return null; // or throw an exception, depending on your needs
                }
            }
        } catch (IOException e) {
            // Handle the IOException
            e.printStackTrace(); // Log or handle the exception appropriately
            return null; // or throw an exception, depending on your needs
        }
    }

    public static boolean checkDigitalSignPDF(InputStream inputStream, String nameSign, PublicKey publicKey) {
        try {
            PdfDocument pdfDoc = new PdfDocument(new PdfReader(inputStream));
            SignatureUtil signUtil = new SignatureUtil(pdfDoc);
            List<String> names = signUtil.getSignatureNames();
            for (String name : names) {
                if (name.equals(nameSign)) {
                    PdfPKCS7 pkcs7 = signUtil.readSignatureData(name);
                    boolean signatureIntegrityAndAuthenticity = pkcs7.verifySignatureIntegrityAndAuthenticity();
                    boolean digitalSignCheck = checkDigitalSign(pkcs7, publicKey);
                    pdfDoc.close();
                    inputStream.close();
                    return signatureIntegrityAndAuthenticity && digitalSignCheck;
                }
            }
            pdfDoc.close();
            inputStream.close();
        } catch (IOException | GeneralSecurityException e) {
            e.printStackTrace();
        }
        return false;
    }

    private static boolean checkDigitalSign(PdfPKCS7 pkcs7, PublicKey publicKey) {
        try {
            pkcs7.getSigningCertificate().verify(publicKey);
            return true;
        } catch (InvalidKeyException | SignatureException | NoSuchProviderException | NoSuchAlgorithmException |
                 CertificateException ex) {
            return false;
        }
    }
}
