package vn.edu.hcmuaf.fit.controller.api.nhapxuat.chitietnhap;

import vn.edu.hcmuaf.fit.controller.api.nhapxuat.ImportInvoiceDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;
import java.util.concurrent.CompletableFuture;

public class ImportInvoiceDetailDAO extends AbstractDAO<ImportInvoiceDetail> {
    public ImportInvoiceDetailDAO() {
        super("import_invoice_detail");
    }

    public void save(ImportInvoiceDetail i) {
        i.setCreated_at(new Timestamp(System.currentTimeMillis()));
        i.setUpdated_at(new Timestamp(System.currentTimeMillis()));

        CompletableFuture<Void> insertInvoiceDetailFuture = CompletableFuture.runAsync(() -> {
            insert("insert into import_invoice_detail(import_invoiceId, phoneId, total, `price`, capId, `created_at`, updated_at) " +
                    "values (:t.import_invoiceId, :t.phoneId, :t.total, :t.price, :t.capId, :t.created_at, :t.updated_at)", i);
        });

        CompletableFuture<Void> updatePhoneCapFuture = CompletableFuture.runAsync(() -> {
//            new PhoneCapDAO().update("update phone_cap set priceImp=" + i.getPrice() + ", priceOr = CASE WHEN priceImp is not null and priceImp > " + i.getPrice() + " THEN " + i.getPrice() + " ELSE " + (i.getPrice() + i.getPrice() * 0.2) + " END , updated_at='" + new Timestamp(System.currentTimeMillis()) + "', quantity=" + (i._phoneCap().getQuantity() + i.getTotal()) + " where phoneId=" + i.getPhoneId() + " and capId=" + i.getCapId() + " and agencyId=" + i._importInvoice().getAgencyId(), null);
            new PhoneCapDAO().update("update phone_cap set priceImp=" + i.getPrice() + ", priceOr = CASE WHEN priceImp is not null and priceImp > " + i.getPrice() + " THEN " + i.getPrice() + " ELSE " + (i.getPrice() + i.getPrice() * 0.2) + " END , updated_at='" + new Timestamp(System.currentTimeMillis()) + "', quantity=" + (i._phoneCap().getQuantity() + i.getTotal()) + ", status='còn hàng' where phoneId=" + i.getPhoneId() + " and capId=" + i.getCapId() + " and agencyId=" + i._importInvoice().getAgencyId(), null);

        });
        CompletableFuture<Void> updatePhoneCapFuture2 = CompletableFuture.runAsync(() -> {

//            new PhoneCapDAO().update("update phone_cap set priceSale = "+(i._phone().getSaleId()!=null?" priceOr +priceOr * "+i._phone()._sale().getValue()/100: " priceOr") +", updated_at='" + new Timestamp(System.currentTimeMillis()) + "' where phoneId=" + i.getPhoneId() + " and capId=" + i.getCapId() + " and agencyId=" + i._importInvoice().getAgencyId(), null);
            new PhoneCapDAO().update("update phone_cap set priceSale = "+(i._phone().getSaleId()!=null?" priceOr +priceOr* "+i._phone()._sale().getValue()/100: " priceOr") +", updated_at='" + new Timestamp(System.currentTimeMillis()) + "', status='còn hàng' where phoneId=" + i.getPhoneId() + " and capId=" + i.getCapId() + " and agencyId=" + i._importInvoice().getAgencyId(), null);

        });

        CompletableFuture<Void> updateImportInvoiceFuture = CompletableFuture.runAsync(() -> {
            new ImportInvoiceDAO().update("update import_invoice set `total`=total+" + i.getTotal() + ", `price`=price+" + (i.getPrice() * i.getTotal()) + ", updated_at='" + new Timestamp(System.currentTimeMillis()) + "' where id=" + i._importInvoice().getId(), null);
        });

        CompletableFuture<Void> combinedFuture = CompletableFuture.allOf(insertInvoiceDetailFuture, updatePhoneCapFuture,updatePhoneCapFuture2, updateImportInvoiceFuture);

        combinedFuture.whenComplete((result, ex) -> {
            if (ex != null) {
                ex.printStackTrace(); // Handle or log the error
            } else {
                System.out.println("Save operation completed successfully");
            }
        });
    }

    public boolean update(ImportInvoiceDetail i) {
        i.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return update("update import_invoice_detail set import_invoiceId=:t.import_invoiceId, phoneId=:t.phoneId, total=:t.total" +
                "price=:t.price,  date_of=:t.date_of, updated_at=:t.updated_at, colorId=:t.colorId where phoneId=:t.phoneId and colorId=:t.colorId", i);
    }

    public void delete(ImportInvoiceDetail i) {
        update("delete from import_invoice_detail where  phoneId=:t.phoneId and colorId=:t.colorId", i);
    }
}
