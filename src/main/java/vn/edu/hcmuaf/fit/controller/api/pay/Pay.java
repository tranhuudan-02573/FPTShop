package vn.edu.hcmuaf.fit.controller.api.pay;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

import java.sql.Timestamp;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class Pay extends Base<Pay> {
    private Integer vnp_TxnRef;
    private String vnp_OrderInfo;
    private String vnp_TransactionNo;
    private String vnp_BankTranNo;
    private String vnp_BankCode;
    private Timestamp vnp_PayDate;
    private String vnp_TmnCode;
    private String status;
    private Integer vnp_TransactionStatus;
    private Integer vnp_Amount;
    public Order _order() {
        return new OrderDAO().get(" and id = " + vnp_TxnRef, Order.class, null).get();
    }

}
