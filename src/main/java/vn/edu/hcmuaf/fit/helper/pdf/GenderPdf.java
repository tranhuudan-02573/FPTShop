package vn.edu.hcmuaf.fit.helper.pdf;

import com.itextpdf.kernel.colors.ColorConstants;
import com.itextpdf.kernel.colors.DeviceRgb;
import com.itextpdf.kernel.geom.PageSize;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfDocumentInfo;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.borders.Border;
import com.itextpdf.layout.element.Cell;
import com.itextpdf.layout.element.Paragraph;
import com.itextpdf.layout.element.Table;
import com.itextpdf.layout.properties.TextAlignment;
import com.itextpdf.layout.properties.VerticalAlignment;
import vn.edu.hcmuaf.fit.api.caps.Cap;
import vn.edu.hcmuaf.fit.api.colors.Color;
import vn.edu.hcmuaf.fit.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.web.cart.PaymentController;
import vn.edu.hcmuaf.fit.helper.format.FormatMoney;
import vn.edu.hcmuaf.fit.helper.format.FormatTime;

import java.io.*;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class GenderPdf {


    public static InputStream generatePDF(PaymentController.Order2 orders, String hash) {

        DeviceRgb deviceRgb = new DeviceRgb(63, 169, 219);
        try (ByteArrayOutputStream outputStream = new ByteArrayOutputStream()) {
            PdfWriter pdfWriter = new PdfWriter(outputStream);

            PdfDocument pdfDocument = new PdfDocument(pdfWriter);
            Document document = new Document(pdfDocument);
            pdfDocument.setDefaultPageSize(PageSize.A4);
            PdfDocumentInfo documentInfo = pdfDocument.getDocumentInfo();
            documentInfo.setMoreInfo("hash", hash);
            float col = 280f;
            float[] columnWidth = {col, col};
            Table table = new Table(columnWidth);

            table.setBackgroundColor(deviceRgb).setFontColor(ColorConstants.WHITE);

            table.addCell(new Cell().add(new Paragraph("INVOICE")).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE).setMarginTop(30f).setMarginBottom(30f).setFontSize(30f).setBorder(Border.NO_BORDER));
            table.addCell(new Cell().add(new Paragraph("SHOP PHONE\nNong Lam University\n0123456789")).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE).setMarginTop(30f).setMarginBottom(30f).setFontSize(10f).setBorder(Border.NO_BORDER));

            float[] colWidth = {80, 250, 100, 130};
            Table customerInfoTable = new Table(colWidth);
            customerInfoTable.addCell(new Cell(0, 4).add(new Paragraph("Customer Information").setBold()).setBorder(Border.NO_BORDER));
            customerInfoTable.addCell(new Cell(6, 10).add(new Paragraph("Invoice Information").setBold()).setBorder(Border.NO_BORDER));

            customerInfoTable.addCell(new Cell().add(new Paragraph("name:")).setBorder(Border.NO_BORDER));
            customerInfoTable.addCell(new Cell().add(new Paragraph(orders.getOrder().getName())).setBorder(Border.NO_BORDER));
            customerInfoTable.addCell(new Cell().add(new Paragraph("invoice No:")).setBorder(Border.NO_BORDER));
            customerInfoTable.addCell(new Cell().add(new Paragraph(String.valueOf(orders.getOrder().getId()))).setBorder(Border.NO_BORDER));
            customerInfoTable.addCell(new Cell().add(new Paragraph("phone:")).setBorder(Border.NO_BORDER));
            customerInfoTable.addCell(new Cell().add(new Paragraph(orders.getOrder().getPhone())).setBorder(Border.NO_BORDER));
            customerInfoTable.addCell(new Cell().add(new Paragraph("time trans :")).setBorder(Border.NO_BORDER));
            customerInfoTable.addCell(new Cell().add(new Paragraph(String.valueOf(orders.getOrder().getFeeship())).setBorder(Border.NO_BORDER)));
            customerInfoTable.addCell(new Cell().add(new Paragraph("address:")).setBorder(Border.NO_BORDER));
            customerInfoTable.addCell(new Cell().add(new Paragraph(FormatTime.format(orders.getOrder().getTimeTran(), false)).setBorder(Border.NO_BORDER)));
            customerInfoTable.addCell(new Cell().add(new Paragraph("fee ship:")).setBorder(Border.NO_BORDER));
            customerInfoTable.addCell(new Cell().add(new Paragraph(FormatMoney.format(orders.getOrder().getFeeship())).setBorder(Border.NO_BORDER)));
            customerInfoTable.addCell(new Cell().add(new Paragraph("status:")).setBorder(Border.NO_BORDER));
            customerInfoTable.addCell(new Cell().add(new Paragraph(String.valueOf(orders.getOrder().getStatus())).setBorder(Border.NO_BORDER)));
            float[] itemInfoColWidth = {80, 80, 80, 80, 80, 80, 80};
            Table itemInfoTable = new Table(itemInfoColWidth);

            //header
            itemInfoTable.addCell(new Cell().add(new Paragraph("name").setBold()).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));
            itemInfoTable.addCell(new Cell().add(new Paragraph("color").setBold()).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));
            itemInfoTable.addCell(new Cell().add(new Paragraph("amount").setBold()).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));
            itemInfoTable.addCell(new Cell().add(new Paragraph("price origin ").setBold()).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));
            itemInfoTable.addCell(new Cell().add(new Paragraph("price sale ").setBold()).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));
            itemInfoTable.addCell(new Cell().add(new Paragraph("total price ").setBold()).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));
            itemInfoTable.addCell(new Cell().add(new Paragraph("infor").setBold()).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));

            //items
            for (PaymentController.OrderDetail2 entry : orders.getOrderDetails()) {
                itemInfoTable.addCell(new Cell().add(new Paragraph(entry.getPhone().getName())).setTextAlignment(TextAlignment.LEFT).setVerticalAlignment(VerticalAlignment.MIDDLE));
                itemInfoTable.addCell(new Cell().add(new Paragraph(entry.getOrderDetail().getColor().getName())).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));
                itemInfoTable.addCell(new Cell().add(new Paragraph(entry.getOrderDetail().getQuantity() + "")).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));
                itemInfoTable.addCell(new Cell().add(new Paragraph(FormatMoney.format(entry.getOrderDetail()._phoneCap().getPriceOr()))).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));
                itemInfoTable.addCell(new Cell().add(new Paragraph(FormatMoney.format(entry.getOrderDetail()._phoneCap().getPriceSale()))).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));
                itemInfoTable.addCell(new Cell().add(new Paragraph(FormatMoney.format(entry.getOrderDetail().getTotalPrice()))).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));
                itemInfoTable.addCell(new Cell().add(new Paragraph(entry.getOrderDetail().getPhone().getWeight() + "x" + entry.getOrderDetail().getPhone().getLength() + "x" + entry.getOrderDetail().getPhone().getWeight() + "x" + entry.getOrderDetail().getPhone().getHeight()
                )).setTextAlignment(TextAlignment.CENTER).setVerticalAlignment(VerticalAlignment.MIDDLE));


            }
            itemInfoTable.addCell(new Cell().add(new Paragraph("")).setBackgroundColor(deviceRgb).setBorder(Border.NO_BORDER));

            itemInfoTable.addCell(new Cell().add(new Paragraph("")).setBackgroundColor(deviceRgb).setBorder(Border.NO_BORDER));
            itemInfoTable.addCell(new Cell().add(new Paragraph(FormatMoney.format(orders.getOrder().getTotalMount()))).setTextAlignment(TextAlignment.CENTER).setBackgroundColor(deviceRgb).setBorder(Border.NO_BORDER));

            itemInfoTable.addCell(new Cell().add(new Paragraph(FormatMoney.format(orders.getOrder().getPriceOr()))).setTextAlignment(TextAlignment.CENTER).setBackgroundColor(deviceRgb).setBorder(Border.NO_BORDER));

            itemInfoTable.addCell(new Cell().add(new Paragraph(FormatMoney.format(orders.getOrder().getPriceSale()))).setTextAlignment(TextAlignment.CENTER).setBackgroundColor(deviceRgb).setBorder(Border.NO_BORDER));

            itemInfoTable.addCell(new Cell().add(new Paragraph(orders.getOrder().getTotal() + "")).setTextAlignment(TextAlignment.CENTER).setBackgroundColor(deviceRgb).setBorder(Border.NO_BORDER));
            itemInfoTable.addCell(new Cell().add(new Paragraph("")).setBackgroundColor(deviceRgb).setBorder(Border.NO_BORDER));


            document.add(table);
            document.add(new Paragraph("\n"));
            document.add(customerInfoTable);
            document.add(new Paragraph("\n"));
            document.add(itemInfoTable);
            document.close();
            return new ByteArrayInputStream(outputStream.toByteArray());


        } catch (IOException e) {
            throw new RuntimeException(e);
        }

    }


}
