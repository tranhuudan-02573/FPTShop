package vn.edu.hcmuaf.fit.api.nhapxuat.chitietxuat;

import vn.edu.hcmuaf.fit.api.nhapxuat.ImportInvoiceDAO;
import vn.edu.hcmuaf.fit.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;
import java.util.concurrent.CompletableFuture;

public class ExportInvoiceDetailDAO extends AbstractDAO<ExportInvoiceDetail> {
    public ExportInvoiceDetailDAO() {
        super("export_invoice_detail");

    }
    private static ExportInvoiceDetailDAO instance;

    public static ExportInvoiceDetailDAO getInstance() {
        if (instance == null) {
            instance = new ExportInvoiceDetailDAO();
        }
        return instance;
    }
    public void save(ExportInvoiceDetail ex) {
        ex.setCreated_at(new Timestamp(System.currentTimeMillis()));
        ex.setUpdated_at(new Timestamp(System.currentTimeMillis()));


        CompletableFuture<Void> insertInvoiceDetailFuture = CompletableFuture.runAsync(() -> {
            insert("insert into export_invoice_detail(export_invoiceId, phoneId, total, price,created_at, updated_at)" +
                    " values (:t.export_invoiceId, :t.phoneId, :t.total, :t.price, :t.created_at, :t.updated_at)", ex);
        });

        CompletableFuture<Void> updatePhoneCapFuture = CompletableFuture.runAsync(() -> {
            new PhoneCapDAO().update("update phone_cap set updated_at='" + new Timestamp(System.currentTimeMillis()) + "', quantity=quantity-" + ex.getTotal() + " where phoneId=" + ex.getPhoneId() + " and capId=" + ex.getCapId() + " and agencyId=" + ex._exportInvoice().getAgencyId(), null);
        });

        CompletableFuture<Void> updateImportInvoiceFuture = CompletableFuture.runAsync(() -> {
            new ImportInvoiceDAO().update("update export_invoice set `total`=total-" + ex.getTotal() + ", `price`=price-" + ex.getPrice() + ", updated_at='" + new Timestamp(System.currentTimeMillis()) + "' where id=" + ex._exportInvoice().getId(), null);
        });

        CompletableFuture<Void> combinedFuture = CompletableFuture.allOf(insertInvoiceDetailFuture, updatePhoneCapFuture, updateImportInvoiceFuture);

        combinedFuture.whenComplete((result, e) -> {
            if (e != null) {
                e.printStackTrace(); // Handle or log the error
            } else {
                System.out.println("Save operation completed successfully");
            }
        });


    }

    public boolean update(ExportInvoiceDetail ex) {
        ex.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return update("update export_invoice_detail set import_invoiceId=:t.import_invoiceId, phoneId=:t.phoneId, total=:t.total, price=:t.price," +
                " date_of=:t.expiration_date,  updated_at=:t.updated_at, colorId=:t.colorId where phoneId=:t.phoneId and colorId=:t.colorId", ex);
    }

    public void delete(ExportInvoiceDetail ex) {
        update("delete from export_invoice_detail where phoneId=:t.phoneId and colorId=:t.colorId", ex);
    }
}
