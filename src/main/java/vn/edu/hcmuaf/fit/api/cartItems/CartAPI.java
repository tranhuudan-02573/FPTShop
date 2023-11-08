package vn.edu.hcmuaf.fit.api.cartItems;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.gson.Gson;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.until.HttpUtil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet(name = "CartAPI", value = "/api/cart")
public class CartAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String json = "";
        String name = request.getParameter("name");
        Carts carts = (Carts) SessionUntil.get(request, Variable.Global.CART.toString());
        System.out.println(carts);
        if (name.equals("cart"))
            json = new Gson().toJson(carts.toCartView());
        else if (name.equals("wish"))
            json = new Gson().toJson(carts.getAll(true).size());
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(json);


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        CartItem cartItem = HttpUtil.of(request.getReader()).toModel(CartItem.class);
        Carts carts = (Carts) SessionUntil.get(request, Variable.Global.CART.toString());
        carts.add(cartItem);
        SessionUntil.set(request, Variable.Global.CART.toString(), carts);
        System.out.println(carts);
        response.setContentType("application/json");
        Map<String, String> resultMap = new HashMap<>();

        if (cartItem.getIsSave()) {
            resultMap.put("name", "wish");
        } else {
            resultMap.put("name", "cart");
        }
        mapper.writeValue(response.getOutputStream(), resultMap);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        CartItem[] cartItem = HttpUtil.of(request.getReader()).listModel(CartItem[].class);
        Carts carts = (Carts) SessionUntil.get(request, Variable.Global.CART.toString());
        System.out.println(cartItem[0]);
        System.out.println(cartItem[1]);
        System.out.println(carts);
        carts.update(cartItem[0], cartItem[1]);
        SessionUntil.set(request, Variable.Global.CART.toString(), carts);
        response.setContentType("application/json");
        Map<String, String> resultMap = new HashMap<>();

        resultMap.put("name", "cart");
        mapper.writeValue(response.getOutputStream(), resultMap);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        CartItem cartItem = HttpUtil.of(request.getReader()).toModel(CartItem.class);
        Carts carts = (Carts) SessionUntil.get(request, Variable.Global.CART.toString());
        carts.remove(cartItem);
        SessionUntil.set(request, Variable.Global.CART.toString(), carts);
        response.setContentType("application/json");
        Map<String, String> resultMap = new HashMap<>();

        if (cartItem.getIsSave()) {
            resultMap.put("name", "wish");
        } else {
            resultMap.put("name", "cart");
        }
        mapper.writeValue(response.getOutputStream(), resultMap);

    }
}
