package vn.edu.hcmuaf.fit.helper.pdf;

import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfReader;
import com.itextpdf.signatures.CertificateInfo;
import com.itextpdf.signatures.PdfPKCS7;
import com.itextpdf.signatures.SignatureUtil;
import vn.edu.hcmuaf.fit.api.bills.Bill;
import vn.edu.hcmuaf.fit.api.bills.BillDAO;
import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.helper.cer.Cer;
import vn.edu.hcmuaf.fit.helper.cer.PDFDigitalSigning;
import vn.edu.hcmuaf.fit.helper.convert.ConvertToBytes;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.*;
import java.security.cert.CertificateException;
import java.security.cert.X509Certificate;
import java.util.List;

public class PDFChecker {
    //    public static void main(String[] args) throws GeneralSecurityException, IOException {
//        InputStream data2 = BillDAO.getInstance().getBill(" and id= 11").get().getData();
//        InputStream data = CerDAO.getInstance().getCer(" and id = 17").get().getData();
//
//        InputStream isok = Cer.signBill(data2, data, "123123");
////        Bill bill = new Bill();
////        bill.setId(11);
////        bill.setUpdated_at(new java.sql.Timestamp(System.currentTimeMillis()));
////        bill.setDataSign(isok);
//
////        BillDAO.getInstance().update(" update bills set status='đã ký' ,  data_sign = :t.dataSign, updated_at = :t.updated_at where id = :t.id", bill);
//
//
//        InputStream billInputStream = BillDAO.getInstance().getBill(" and id=11").get().getDataSign();
//        if (billInputStream.markSupported()) {
//            billInputStream.reset();
//        } else {
//            // If mark is not supported, create a new ByteArrayInputStream
//            byte[] billBytes = billInputStream.readAllBytes();
//            billInputStream = new ByteArrayInputStream(billBytes);
//
//        }
//        verifyPdfSignedIntegrity(billInputStream);
//    }
    public static void main(String[] args) throws IOException {

        InputStream cer = CerDAO.getInstance().getCer(" and id = 17").get().getData();
        cer = get(cer);
        InputStream inputStream = PDFDigitalSigning.changePasswordKeyStore(cer, "123123", "123456");
        System.out.println(inputStream);

        String s1 = ConvertToBytes.inputStreamToBase64String(inputStream);

        String s = ConvertToBytes.inputStreamToBase64String(cer);

        System.out.println(s1.equals(s));

    }

    public static InputStream get(InputStream in) throws IOException {
        if (in.markSupported()) {
            in.reset();
        } else {
            // If mark is not supported, create a new ByteArrayInputStream
            byte[] billBytes = in.readAllBytes();
            in = new ByteArrayInputStream(billBytes);

        }
        return in;
    }


    public static boolean checkDigitalSignPDF(InputStream inputStream, String nameSign, PublicKey publicKey) {
        try {
            inputStream = get(inputStream);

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

    public static void verifyPdfSignedIntegrity(InputStream resource) throws IOException, GeneralSecurityException {
        PdfDocument pdfDoc = new PdfDocument(new PdfReader(resource));
        SignatureUtil signUtil = new SignatureUtil(pdfDoc);
        List<String> names = signUtil.getSignatureNames();
        for (String name : names) {
            System.out.println("===== " + name + " =====");
            System.out.println("Signature covers whole document: " + signUtil.signatureCoversWholeDocument(name));
            System.out.println("Document revision: " + signUtil.getRevision(name) + " of " + signUtil.getTotalRevisions());
            try {
                PdfPKCS7 pkcs7 = signUtil.readSignatureData(name);
                System.out.println("Subject: " + CertificateInfo.getSubjectFields(pkcs7.getSigningCertificate()));
                System.out.println("Integrity check OK? " + pkcs7.verifySignatureIntegrityAndAuthenticity());
                X509Certificate signingCertificate = pkcs7.getSigningCertificate();
                System.out.println("Subject: " + signingCertificate.getSubjectDN());
                System.out.println("Issuer: " + signingCertificate.getIssuerDN());
                System.out.println("Serial Number: " + signingCertificate.getSerialNumber());
                System.out.println("Not Before: " + signingCertificate.getNotBefore());
                System.out.println("Not After: " + signingCertificate.getNotAfter());
                System.out.println("Integrity check OK? " + pkcs7.verifySignatureIntegrityAndAuthenticity());

            } catch (InvalidKeyException e) {
                System.out.println("Error reading signature data for " + name + ": Invalid Key - " + e.getMessage());
            } catch (Exception e) {
                System.out.println("Error reading signature data for " + name + ": " + e.getMessage());
            }
        }
        pdfDoc.close();
        System.out.println();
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
