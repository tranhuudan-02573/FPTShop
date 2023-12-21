package vn.edu.hcmuaf.fit.helper.pdf;

import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfReader;
import com.itextpdf.signatures.PdfPKCS7;
import com.itextpdf.signatures.SignatureUtil;

import java.io.IOException;
import java.io.InputStream;
import java.security.*;
import java.security.cert.CertificateException;
import java.util.List;

public class PDFChecker {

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
