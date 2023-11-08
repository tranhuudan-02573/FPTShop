package vn.edu.hcmuaf.fit.helper;

import vn.edu.hcmuaf.fit.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.api.orders.Order;
import vn.edu.hcmuaf.fit.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.api.pay.Pay;
import vn.edu.hcmuaf.fit.api.pay.PayDAO;
import vn.edu.hcmuaf.fit.db.DBProperties;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.mail.*;
import javax.mail.internet.*;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.net.URISyntaxException;
import java.util.Properties;

public class MailReceipt {

    public static void send(String to, int order, String token) {

        try {
            Properties pr = System.getProperties();
            pr.put("mail.smtp.host", DBProperties.getMailHost());
            pr.put("mail.smtp.port", DBProperties.getMailPort());
            pr.put("mail.smtp.auth", "true");
            pr.put("mail.smtp.ssl.enable", "true");
//        pr.put("mail.smtp.socketFactory.port","465");
//        pr.put("mail.smtp.socketFactory.class","javax.net.ssl.SSLSocketFactory");


            Session session = Session.getInstance(pr, new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {

                    return new PasswordAuthentication(DBProperties.getMailFrom(), DBProperties.getMailPassword());
                }
            });
            session.setDebug(true);

            Message mess = new MimeMessage(session);

            Multipart multipart = new MimeMultipart();
            MimePart textPart = new MimeBodyPart();

            mess.setFrom(new InternetAddress(DBProperties.getMailFrom()));
            mess.addRecipient(Message.RecipientType.TO, new InternetAddress(to));

            mess.setSubject("Hóa đơn mua hàng");
            multipart.addBodyPart((BodyPart) textPart);
            textPart.setContent(receiptEmail(order, token), "text/html; charset=utf-8");
            mess.setContent(multipart);
            Transport.send(mess);


        } catch (MessagingException e) {
            throw new IllegalStateException("failed to send email");
        } catch (IOException | URISyntaxException e) {
            throw new RuntimeException(e);
        }
    }

    public static void send3(String to, int order) {

        try {
            Properties pr = System.getProperties();
            pr.put("mail.smtp.host", DBProperties.getMailHost());
            pr.put("mail.smtp.port", DBProperties.getMailPort());
            pr.put("mail.smtp.auth", "true");
            pr.put("mail.smtp.ssl.enable", "true");

            Session session = Session.getInstance(pr, new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {

                    return new PasswordAuthentication(DBProperties.getMailFrom(), DBProperties.getMailPassword());
                }
            });
            session.setDebug(true);

            Message mess = new MimeMessage(session);

            Multipart multipart = new MimeMultipart();
            MimePart textPart = new MimeBodyPart();

            mess.setFrom(new InternetAddress(DBProperties.getMailFrom()));
            mess.addRecipient(Message.RecipientType.TO, new InternetAddress(to));

            mess.setSubject("Hóa đơn mua hàng");
            multipart.addBodyPart((BodyPart) textPart);
            textPart.setContent(receiptEmail(order), "text/html; charset=utf-8");
            mess.setContent(multipart);
            Transport.send(mess);


        } catch (MessagingException e) {
            throw new IllegalStateException("failed to send email");
        } catch (IOException | URISyntaxException e) {
            throw new RuntimeException(e);
        }
    }

    public static void send2(HttpServletRequest request, String to, String action) {

        try {
            Properties pr = System.getProperties();
            pr.put("mail.smtp.host", DBProperties.getMailHost());
            pr.put("mail.smtp.port", DBProperties.getMailPort());
            pr.put("mail.smtp.auth", "true");
            pr.put("mail.smtp.ssl.enable", "true");
//        pr.put("mail.smtp.socketFactory.port","465");
//        pr.put("mail.smtp.socketFactory.class","javax.net.ssl.SSLSocketFactory");


            Session session = Session.getInstance(pr, new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {

                    return new PasswordAuthentication(DBProperties.getMailFrom(), DBProperties.getMailPassword());
                }
            });
            session.setDebug(true);

            Message mess = new MimeMessage(session);

            Multipart multipart = new MimeMultipart();
            MimePart textPart = new MimeBodyPart();

            mess.setFrom(new InternetAddress(DBProperties.getMailFrom()));
            mess.addRecipient(Message.RecipientType.TO, new InternetAddress(to));

            mess.setSubject("Hóa đơn mua hàng");
            multipart.addBodyPart((BodyPart) textPart);
            textPart.setContent(action, "text/html; charset=utf-8");
            mess.setContent(multipart);
            Transport.send(mess);


        } catch (MessagingException e) {
            throw new IllegalStateException("failed to send email");
        }
    }

    private static String receiptEmail(int id, String token) throws IOException, URISyntaxException {
        Order order = new OrderDAO().get(" and id = " + id, Order.class, null).get();
        String name = order.getUserId() != null ? order._user().getName() : order._customer().getName();
        String address = order.getUserId() != null ? order._user().getAddress() : order._customer().getAddress();
        StringBuilder sb = new StringBuilder();
        sb.append("<!DOCTYPE html>\n")
                .append("<html>\n")
                .append("<head>\n")
                .append("<style>\n")
                .append("table {\n")
                .append("  font-family: arial, sans-serif;\n")
                .append("  border-collapse: collapse;\n")
                .append("  width: 100%;\n")
                .append("}\n")
                .append("\n")
                .append("td, th {\n")
                .append("  border: 1px solid #dddddd;\n")
                .append("  text-align: left;\n")
                .append("  padding: 8px;\n")
                .append("}\n")
                .append("\n")
                .append("tr:nth-child(even) {\n")
                .append("  background-color: #dddddd;\n")
                .append("}\n")
                .append("</style>\n")
                .append("</head>\n")
                .append("<body>\n")
                .append("\n")
                .append("<h2>xin chào </h2>\n")
                .append(name)
                .append("<table>\n")
                .append("  <tr>\n")
                .append("    <th>mã</th>\n")
                .append("    <th>tên</th>\n")
                .append("    <th>màu</th>\n")
                .append("    <th>số lượng</th>\n")
                .append("    <th>giá gốc</th>\n")
                .append("    <th>giá sale</th>\n")
                .append("     <th>tổng</th>\n")
                .append("    <th>thông số</th>\n")
                .append("  </tr>\n");

        for (OrderDetail od : order._orderDetails()) {
            sb.append("  <tr>\n")
                    .append("    <td>\n")
                    .append(od.getId())
                    .append("    <td>\n")
                    .append(od._phoneCap().buildName())
                    .append(" </td>\n")
                    .append("    <td>\n")
                    .append(od._phoneColor()._color().getName())
                    .append("</td>\n")
                    .append("    <td>\n").append(od.getQuantity())
                    .append(" Cái")
                    .append("</td>\n")
                    .append("    <td>\n")
                    .append(FormatMoney.format(od._phoneCap().getPriceOr()))
                    .append("</td>\n")
                    .append("    <td>\n")
                    .append(FormatMoney.format(od._phoneCap().getPriceSale()))
                    .append("</td>\n")
                    .append("    <td>\n")
                    .append(FormatMoney.format(od.getTotalPrice()))
                    .append("</td>\n")
                    .append("    <td>\n")
                    .append(od.getPhone().getHeight())
                    .append("cm x ")
                    .append(od.getPhone().getWidth())
                    .append("cm x ")
                    .append(od.getPhone().getWeight())
                    .append("g x ")
                    .append(od.getPhone().getLength())
                    .append("cm ")
                    .append("</td>\n")
                    .append(" </tr>\n");
        }

        sb.append("</table>\n")
                .append("<h3>mã đơn hàng:\n")
                .append(order.getId())
                .append("</h3>\n")

                .append("<h3>ngày tạo:\n")
                .append(FormatTime.format(order.getCreated_at(), false))
                .append("</h3>\n")
                .append("<h3>số điện thoại nhận hàng:\n")
                .append(order.getPhone())
                .append("</h3>\n")
                .append("<h3>địa chỉ:\n")
                .append(address)
                .append("</h3>\n")
                .append("<h3>tổng giảm giá:\n")
                .append(FormatMoney.format(order.getDiscount()))
                .append("</h3>\n")
                .append("<h3>tổng số lượng:\n").append(order.getTotalMount()).append(" Cái")
                .append("</h3>\n")
                .append("<h3>tổng giá gốc:\n")
                .append(FormatMoney.format(order.getPriceOr()))
                .append("</h3>\n")
                .append("<h3>tổng giá sale:\n")
                .append(FormatMoney.format(order.getPriceSale()))
                .append("</h3>\n")
                .append("<h3>tổng thanh toán:\n")
                .append(FormatMoney.format(order.getTotal()))
                .append("</h3>\n")
                .append("<h3>nơi giao: tỉnh: ")
                .append(TranportUntil.getNameTinh(order.getProvinceID()))
                .append(" huyện: ")
                .append(TranportUntil.getNameHuyen(order.getProvinceID(), order.getDistrictID()))
                .append(" xã: \n")
                .append(TranportUntil.getNameXa(order.getProvinceID(), order.getDistrictID(), order.getWardCode()))
                .append("</h3>\n")
                .append("<h3>tổng khối lượng:\n")
                .append(order.getWeight())
                .append(" g")
                .append("</h3>\n")
                .append("<h3>tổng chiều dài:\n")
                .append(" cm")
                .append(order.getLength())
                .append(" cm")
                .append("</h3>\n")
                .append("<h3>tổng chiều rộng:\n")
                .append(" cm")
                .append(order.getWidth())
                .append("</h3>\n")
                .append("<h3>phí ship:\n")
                .append(FormatMoney.format(order.getFeeship()))
                .append("</h3>\n")
                .append("<h3>thời gian ship đến:\n")
                .append(FormatTime.format(order.getTimeTran(), false))
                .append("</h3>\n")
                .append("<h3>trạng thái:\n")
                .append(order.getStatus())
                .append("</h3>\n").append("<a href =\"http://localhost:8088/accept-order?token=").append(token).append("&action=cancel\" class=\" btn btn-danger px-5 \" > hủy đơn hàng</a>\n").append("<a href =\"http://localhost:8088/accept-order?token=").append(token).append("&action=accept\" class=\" btn btn-danger px-5 \" > xác nhận đơn hàng</a>\n")
                .append("</body>\n")
                .append("</html>\n");
        return sb.toString();

    }

    private static String receiptEmail(int id) throws IOException, URISyntaxException {
        Order order = new OrderDAO().get(" and id = " + id, Order.class, null).get();
        Pay pay = new PayDAO().get(" and vnp_TransactionStatus = 00 and vnp_TxnRef = " + order.getId(), Pay.class, null).get();
        String name = order.getUserId() != null ? order._user().getName() : order._customer().getName();
        String address = order.getUserId() != null ? order._user().getAddress() : order._customer().getAddress();
        StringBuilder sb = new StringBuilder();
        sb.append("<!DOCTYPE html>\n")
                .append("<html>\n")
                .append("<head>\n")
                .append("<style>\n")
                .append("table {\n")
                .append("  font-family: arial, sans-serif;\n")
                .append("  border-collapse: collapse;\n")
                .append("  width: 100%;\n")
                .append("}\n")
                .append("\n")
                .append("td, th {\n")
                .append("  border: 1px solid #dddddd;\n")
                .append("  text-align: left;\n")
                .append("  padding: 8px;\n")
                .append("}\n")
                .append("\n")
                .append("tr:nth-child(even) {\n")
                .append("  background-color: #dddddd;\n")
                .append("}\n")
                .append("</style>\n")
                .append("</head>\n")
                .append("<body>\n")
                .append("\n")
                .append("<h2>xin chào </h2>\n")
                .append(name)
                .append("<table>\n")
                .append("  <tr>\n")
                .append("    <th>mã</th>\n")
                .append("    <th>tên</th>\n")
                .append("    <th>màu</th>\n")
                .append("    <th>số lượng</th>\n")
                .append("    <th>giá gốc</th>\n")
                .append("    <th>giá sale</th>\n")
                .append("     <th>tổng</th>\n")
                .append("    <th>thông số</th>\n")
                .append("  </tr>\n");

        for (OrderDetail od : order._orderDetails()) {
            sb.append("  <tr>\n")
                    .append("    <td>\n")
                    .append(od.getId())
                    .append("    <td>\n")
                    .append(od._phoneCap().buildName())
                    .append(" </td>\n")
                    .append("    <td>\n")
                    .append(od._phoneColor()._color().getName())
                    .append("</td>\n")
                    .append("    <td>\n").append(od.getQuantity())
                    .append(" Cái")
                    .append("</td>\n")
                    .append("    <td>\n")
                    .append(FormatMoney.format(od._phoneCap().getPriceOr()))
                    .append("</td>\n")
                    .append("    <td>\n")
                    .append(FormatMoney.format(od._phoneCap().getPriceSale()))
                    .append("</td>\n")
                    .append("    <td>\n")
                    .append(FormatMoney.format(od.getTotalPrice()))
                    .append("</td>\n")
                    .append("    <td>\n")
                    .append(od.getPhone().getHeight())
                    .append("cm x ")
                    .append(od.getPhone().getWidth())
                    .append("cm x ")
                    .append(od.getPhone().getWeight())
                    .append("g x ")
                    .append(od.getPhone().getLength())
                    .append("cm ")
                    .append("</td>\n")
                    .append(" </tr>\n");
        }

        sb.append("</table>\n")
                .append("<h3>mã đơn hàng:\n")
                .append(order.getId())
                .append("</h3>\n")

                .append("<h3>ngày tạo:\n")
                .append(FormatTime.format(order.getCreated_at(), false))
                .append("</h3>\n")
                .append("<h3>số điện thoại nhận hàng:\n")
                .append(order.getPhone())
                .append("</h3>\n")
                .append("<h3>địa chỉ:\n")
                .append(address)
                .append("</h3>\n")
                .append("<h3>tổng giảm giá:\n")
                .append(FormatMoney.format(order.getDiscount()))
                .append("</h3>\n")
                .append("<h3>tổng số lượng:\n").append(order.getTotalMount()).append(" Cái")
                .append("</h3>\n")
                .append("<h3>tổng giá gốc:\n")
                .append(FormatMoney.format(order.getPriceOr()))
                .append("</h3>\n")
                .append("<h3>tổng giá sale:\n")
                .append(FormatMoney.format(order.getPriceSale()))
                .append("</h3>\n")
                .append("<h3>tổng thanh toán:\n")
                .append(FormatMoney.format(order.getTotal()))
                .append("</h3>\n")
                .append("<h3>nơi giao: tỉnh: ")
                .append(TranportUntil.getNameTinh(order.getProvinceID()))
                .append(" huyện: ")
                .append(TranportUntil.getNameHuyen(order.getProvinceID(), order.getDistrictID()))
                .append(" xã: \n")
                .append(TranportUntil.getNameXa(order.getProvinceID(), order.getDistrictID(), order.getWardCode()))
                .append("</h3>\n")
                .append("<h3>tổng khối lượng:\n")
                .append(order.getWeight())
                .append(" g")
                .append("</h3>\n")
                .append("<h3>tổng chiều dài:\n")
                .append(" cm")
                .append(order.getLength())
                .append(" cm")
                .append("</h3>\n")
                .append("<h3>tổng chiều rộng:\n")
                .append(" cm")
                .append(order.getWidth())
                .append("</h3>\n")
                .append("<h3>phí ship:\n")
                .append(FormatMoney.format(order.getFeeship()))
                .append("</h3>\n")
                .append("<h3>thời gian ship đến:\n")
                .append(FormatTime.format(order.getTimeTran(), false))
                .append("</h3>\n")
                .append("<h3>trạng thái:\n")
                .append(order.getStatus())
                .append("<h3>vnp_TxnRef:\n")
                .append(pay.getVnp_TxnRef())
                .append("<h3>vnp_OrderInfo:\n")
                .append(pay.getVnp_OrderInfo())
                .append("<h3>vnp_Amount:\n")
                .append(pay.getVnp_Amount())
                .append("<h3>updated_at:\n")
                .append(pay.getUpdated_at())
                .append("<h3>created_at:\n")
                .append(pay.getCreated_at())
                .append("<h3>vnp_TransactionNo:\n")
                .append(pay.getVnp_TransactionNo())
                .append("<h3>vnp_BankTranNo:\n")
                .append(pay.getVnp_BankTranNo())
                .append("<h3>vnp_BankCode:\n")
                .append(pay.getVnp_BankCode())
                .append("<h3>vnp_PayDate:\n")
                .append(pay.getVnp_PayDate())
                .append("<h3>vnp_TmnCode:\n")
                .append(pay.getVnp_TmnCode())
                .append("<h3>vnp_TransactionStatus:\n")
                .append(pay.getVnp_TransactionStatus())
                .append("<h3>status:\n")
                .append(pay.getStatus())
                .append("</body>\n")
                .append("</html>\n");
        return sb.toString();

    }
}
