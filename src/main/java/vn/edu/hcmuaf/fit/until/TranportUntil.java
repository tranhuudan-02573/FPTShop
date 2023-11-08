package vn.edu.hcmuaf.fit.until;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.NonNull;
import org.apache.http.HttpEntity;
import org.apache.http.HttpResponse;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.CloseableHttpResponse;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.entity.ContentType;
import org.apache.http.entity.StringEntity;
import org.apache.http.impl.client.CloseableHttpClient;
import org.apache.http.impl.client.HttpClients;
import org.apache.http.util.EntityUtils;
import org.json.JSONArray;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.config.transport.Transport;
import vn.edu.hcmuaf.fit.config.transport.UTransport;
import vn.edu.hcmuaf.fit.api.transport.TransportDAO;
import vn.edu.hcmuaf.fit.api.transport.TransportModel;

import java.io.IOException;
import java.net.URISyntaxException;
import java.nio.charset.StandardCharsets;
import java.sql.Timestamp;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

public class TranportUntil {

    private static String access_token = null;
    private static Timestamp expiration_time = null;

    public static String getAccessToken(String email, String password) throws IOException {
        // Tạo HTTP client
        CloseableHttpClient httpclient = HttpClients.createDefault();
        HttpPost loginRequest = new HttpPost("http://140.238.54.136/api/auth/login");
        // Tạo request đăng nhập

// Tạo một đối tượng JSONObject từ các biến riêng lẻ
        JSONObject requestBody = new JSONObject();
        requestBody.put("email", email);
        requestBody.put("password", password);
        StringEntity requestEntity = new StringEntity(requestBody.toString(), ContentType.APPLICATION_JSON);

// Bây giờ bạn có một đối tượng JSONObject chứa các trường dữ liệu


        loginRequest.setEntity(requestEntity);

// Bây giờ bạn có một đối tượng JSONObject chứa các trường dữ liệu

        // Gửi request đăng nhập và lấy access token từ response
        HttpResponse loginResponse = httpclient.execute(loginRequest);
        HttpEntity loginEntity = loginResponse.getEntity();
        String loginResult = EntityUtils.toString(loginEntity);
        JSONObject loginJson = new JSONObject(loginResult);
        System.out.println(loginJson);
        String accessToken = loginJson.getString("access_token");
        String type = loginJson.getString("token_type");
        httpclient.close();
        expiration_time = new Timestamp(System.currentTimeMillis() + loginJson.getInt("expires_in"));
        return type + " " + accessToken;
    }

    public static int getTinh(int dic) {
        try {
            for (Map.Entry<Integer, String> entry : getProvinceAPI().entrySet()) {
                Integer key = entry.getKey();
                for (Map.Entry<Integer, String> entry2 : getDistrictsByProvinceID(key).entrySet()) {
                    Integer key2 = entry2.getKey();
                    if (key2 == dic) {
                        return key;
                    }
                }
            }
        } catch (IOException | URISyntaxException e) {
            throw new RuntimeException(e);
        }

        return 0;
    }

    public static String getAccessToken() throws IOException {
        if (access_token == null || expiration_time.before(new Timestamp(System.currentTimeMillis()))) {
            TransportModel tran = new TransportDAO().get(" and active is true", TransportModel.class, null).get();
            access_token = getAccessToken(tran.getEmail(), tran.getPass());
        }
        return access_token;
    }

    public static boolean check(int tinh, int huyen, String xa) throws IOException, URISyntaxException {
        for (Map.Entry<Integer, String> entry : getDistrictsByProvinceID(tinh).entrySet()) {
            Integer key = entry.getKey();
            if (key == huyen) {
                for (Map.Entry<String, String> entry2 : getWardsByDistricID(huyen).entrySet()) {
                    String key2 = entry2.getKey();
                    if (key2.equals(xa)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public static String registerTran(int from_district_id, String from_ward_id, int to_district_id, String to_ward_id, double height, double length, double width, double weight) throws IOException {
        HttpClient httpClient = HttpClients.createDefault();

        HttpPost httpPost = new HttpPost("http://140.238.54.136/api/registerTransport");
        httpPost.setHeader("Authorization", getAccessToken());


// Tạo một đối tượng JSONObject từ các biến riêng lẻ
        JSONObject requestBody = new JSONObject();
        requestBody.put("from_district_id", from_district_id);
        requestBody.put("from_ward_id", from_ward_id);
        requestBody.put("to_district_id", to_district_id);
        requestBody.put("to_ward_id", to_ward_id);
        requestBody.put("height", height);
        requestBody.put("length", length);
        requestBody.put("width", width);
        requestBody.put("weight", weight);
        StringEntity requestEntity = new StringEntity(requestBody.toString(), ContentType.APPLICATION_JSON);

// Bây giờ bạn có một đối tượng JSONObject chứa các trường dữ liệu


        httpPost.setEntity(requestEntity);

        HttpResponse httpResponse = httpClient.execute(httpPost);

        HttpEntity responseEntity = httpResponse.getEntity();
        String responseString = EntityUtils.toString(responseEntity, StandardCharsets.UTF_8);
        JSONObject loginJson = new JSONObject(responseString);
        String status = loginJson.getString("message");
        if (!status.equals("Registered Transport successfully")) {
            return null;
        }
        JSONObject ja = loginJson.getJSONObject("Transport");


        return ja.getString("id");
    }

    public static Boolean registerAccount(String name, String email, String pass, String repass) throws IOException {
        HttpClient httpClient = HttpClients.createDefault();

        HttpPost httpPost = new HttpPost("http://140.238.54.136/api/auth/register");
        JSONObject requestBody = new JSONObject();
        requestBody.put("name", name);
        requestBody.put("email", email);
        requestBody.put("password", pass);
        requestBody.put("password_confirmation", repass);

        StringEntity requestEntity = new StringEntity(requestBody.toString(), ContentType.APPLICATION_JSON);

        httpPost.setEntity(requestEntity);

        HttpResponse httpResponse = httpClient.execute(httpPost);

        HttpEntity responseEntity = httpResponse.getEntity();
        String responseString = EntityUtils.toString(responseEntity, StandardCharsets.UTF_8);
        JSONObject loginJson = new JSONObject(responseString);
        String message = loginJson.getString("message");
        return !message.equals("Validation Error");
    }


    public static Boolean changePass(String old_pass, String new_pass, String new_pass_conf) throws IOException {
        HttpClient httpClient = HttpClients.createDefault();

        HttpPost httpPost = new HttpPost("http://140.238.54.136/api/auth/change_pass");
        httpPost.setHeader("Authorization", getAccessToken());
        JSONObject requestBody = new JSONObject();
        requestBody.put("old_password", old_pass);
        requestBody.put("new_password", new_pass);
        requestBody.put("new_password_confirmation", new_pass_conf);

        StringEntity requestEntity = new StringEntity(requestBody.toString(), ContentType.APPLICATION_JSON);

        httpPost.setEntity(requestEntity);

        HttpResponse httpResponse = httpClient.execute(httpPost);

        HttpEntity responseEntity = httpResponse.getEntity();
        String responseString = EntityUtils.toString(responseEntity, StandardCharsets.UTF_8);
        JSONObject loginJson = new JSONObject(responseString);
        Integer user = loginJson.getInt("user");
        return user == 1;
    }


    public static Timestamp getLeadTime(int from_district_id, String from_ward_id, int to_district_id, String to_ward_id, double height, double length, double width, double weight) throws IOException {
        HttpClient httpClient = HttpClients.createDefault();

        HttpPost httpPost = new HttpPost("http://140.238.54.136/api/leadTime");
        httpPost.setHeader("Authorization", getAccessToken());

        JSONObject jsonRequest = new JSONObject();
        jsonRequest.put("from_district_id", from_district_id);
        jsonRequest.put("from_ward_id", from_ward_id);
        jsonRequest.put("to_district_id", to_district_id);
        jsonRequest.put("to_ward_id", to_ward_id);
        jsonRequest.put("height", height);
        jsonRequest.put("length", length);
        jsonRequest.put("width", width);
        jsonRequest.put("weight", weight);

        StringEntity requestEntity = new StringEntity(jsonRequest.toString(), ContentType.APPLICATION_JSON);
        httpPost.setEntity(requestEntity);

        HttpResponse httpResponse = httpClient.execute(httpPost);

        HttpEntity responseEntity = httpResponse.getEntity();
        String responseString = EntityUtils.toString(responseEntity, StandardCharsets.UTF_8);
        JSONObject loginJson = new JSONObject(responseString);
        if (loginJson.has("status")) {
            int status = loginJson.getInt("status");
            if (status != 200) {
                return null;
            }
            JSONArray ja = loginJson.getJSONArray("data");
            Integer timestamp = ja.getJSONObject(0).getInt("timestamp");
            return new Timestamp(timestamp * 1000L);
        }
        return new Timestamp(-1);
    }

    public static boolean isJSONValid(String jsonString) {
        try {
            new JSONObject(jsonString);
            return true;
        } catch (org.json.JSONException e) {
            return false;
        }
    }


    public static Integer getCalculateFee(int from_district_id, String from_ward_id, int to_district_id, String to_ward_id, double height, double length, double width, double weight) throws IOException {
        HttpClient httpClient = HttpClients.createDefault();

        HttpPost httpPost = new HttpPost("http://140.238.54.136/api/calculateFee");
        httpPost.setHeader("Authorization", getAccessToken());

        JSONObject jsonRequest = new JSONObject();
        jsonRequest.put("from_district_id", from_district_id);
        jsonRequest.put("from_ward_id", from_ward_id);
        jsonRequest.put("to_district_id", to_district_id);
        jsonRequest.put("to_ward_id", to_ward_id);
        jsonRequest.put("height", height);
        jsonRequest.put("length", length);
        jsonRequest.put("width", width);
        jsonRequest.put("weight", weight);

        StringEntity requestEntity = new StringEntity(jsonRequest.toString(), ContentType.APPLICATION_JSON);
        httpPost.setEntity(requestEntity);

        HttpResponse httpResponse = httpClient.execute(httpPost);

        HttpEntity responseEntity = httpResponse.getEntity();
        String responseString = EntityUtils.toString(responseEntity, StandardCharsets.UTF_8);
        // Thử phân tích chuỗi JSON

        boolean isJSON = isJSONValid(responseString);
        if (isJSON) {
            JSONObject loginJson = new JSONObject(responseString);
            if (loginJson.has("status")) {
                int status = loginJson.getInt("status");
                if (status == 200) {
                    JSONArray ja = loginJson.getJSONArray("data");
                    return ja.getJSONObject(0).getInt("service_fee");
                }
            }
        }


        return -1;
    }

    public static Map<Integer, String> getProvinceAPI() throws IOException, URISyntaxException {

        CloseableHttpClient client = HttpClients.createDefault();
        HttpGet httpGet = new HttpGet("http://140.238.54.136/api/province");

        httpGet.addHeader("Authorization", getAccessToken());
        httpGet.addHeader("Content-Type", "application/json");

        CloseableHttpResponse response = client.execute(httpGet);
        HttpEntity entity = response.getEntity();

        String result = EntityUtils.toString(entity, StandardCharsets.UTF_8);
        JSONObject all = new JSONObject(result);
        JSONObject original = all.getJSONObject("original");

        JSONArray jsonArray = original.getJSONArray("data");

        Map<Integer, String> provinceMap = new HashMap<Integer, String>();
        for (int i = 0; i < jsonArray.length(); i++) {
            JSONObject jsonObject = jsonArray.getJSONObject(i);
            provinceMap.put(jsonObject.getInt("ProvinceID"), jsonObject.getString("ProvinceName"));
        }

        client.close();
        response.close();

        return provinceMap;
    }

    public static Map<Integer, String> getDistrictsByProvinceID(int provinceID) throws
            IOException, URISyntaxException {

        CloseableHttpClient client = HttpClients.createDefault();
        HttpGet httpGet = new HttpGet("http://140.238.54.136/api/district?provinceID=" + provinceID);

        httpGet.addHeader("Authorization", getAccessToken());
        httpGet.addHeader("Content-Type", "application/json");

        CloseableHttpResponse response = client.execute(httpGet);
        HttpEntity entity = response.getEntity();

        String result = EntityUtils.toString(entity, StandardCharsets.UTF_8);
        JSONObject all = new JSONObject(result);
        JSONObject original = all.getJSONObject("original");

        JSONArray jsonArray = original.getJSONArray("data");
        Map<Integer, String> provinceMap = new HashMap<Integer, String>();
        for (int i = 0; i < jsonArray.length(); i++) {
            JSONObject jsonObject = jsonArray.getJSONObject(i);
            provinceMap.put(jsonObject.getInt("DistrictID"), jsonObject.getString("DistrictName"));
        }

        client.close();
        response.close();

        return provinceMap;
    }

    public static String getNameTinhCurrent(@NonNull String tinhID) {
        String rs = "";
        try {
            for (Map.Entry<Integer, String> entry : getProvinceAPI().entrySet()) {
                Integer key = entry.getKey();
                String value = entry.getValue();
                if (Objects.equals(key, Integer.parseInt(tinhID))) {
                    rs = value;
                    break;
                }
            }
        } catch (IOException | URISyntaxException e) {
            throw new RuntimeException(e);
        }
        return rs;
    }


    public static String getNameTinh(@NonNull int tinh) {
        String rs = "";
        try {
            for (Map.Entry<Integer, String> entry : getProvinceAPI().entrySet()) {
                Integer key = entry.getKey();
                String value = entry.getValue();
                if (key == tinh) {
                    rs = value;
                    break;
                }
            }
        } catch (IOException | URISyntaxException e) {
            throw new RuntimeException(e);
        }
        return rs;
    }

    public static String getNameHuyen(int tinh, int huyen) {
        String rs = "";
        try {
            for (Map.Entry<Integer, String> entry : getDistrictsByProvinceID(tinh).entrySet()) {
                Integer key = entry.getKey();
                String value = entry.getValue();
                if (key == huyen) {
                    rs = value;
                    break;
                }
            }
        } catch (IOException | URISyntaxException e) {
            throw new RuntimeException(e);
        }
        return rs;
    }

    public static String getNameXa(int tinh, int huyen, String xa) {
        String rs = "";
        try {
            for (Map.Entry<Integer, String> entry : getDistrictsByProvinceID(tinh).entrySet()) {
                Integer key = entry.getKey();
                if (key == huyen) {
                    for (Map.Entry<String, String> entry2 : getWardsByDistricID(huyen).entrySet()) {
                        String key2 = entry2.getKey();
                        String value2 = entry2.getValue();
                        if (key2.equals(xa)) {
                            rs = value2;
                            break;
                        }
                    }
                }
            }
        } catch (IOException | URISyntaxException e) {
            throw new RuntimeException(e);
        }
        return rs;
    }


    public static Map<String, String> getWardsByDistricID(@NonNull int districID) throws IOException {

        CloseableHttpClient client = HttpClients.createDefault();
        HttpGet httpGet = new HttpGet("http://140.238.54.136/api/ward?districtID=" + districID);

        httpGet.addHeader("Authorization", getAccessToken());
        httpGet.addHeader("Content-Type", "application/json");

        CloseableHttpResponse response = client.execute(httpGet);
        HttpEntity entity = response.getEntity();

        String result = EntityUtils.toString(entity, StandardCharsets.UTF_8);
        JSONObject all = new JSONObject(result);
        JSONObject original = all.getJSONObject("original");
        JSONArray jsonArray = original.getJSONArray("data");

        Map<String, String> provinceMap = new HashMap<String, String>();
        for (int i = 0; i < jsonArray.length(); i++) {
            JSONObject jsonObject = jsonArray.getJSONObject(i);
            provinceMap.put(jsonObject.getString("WardCode"), jsonObject.getString("WardName"));
        }

        client.close();
        response.close();

        return provinceMap;
    }

    public static List<Transport> getAllTranport() throws IOException {
        ObjectMapper objectMapper = new ObjectMapper();

        CloseableHttpClient client = HttpClients.createDefault();

        HttpGet httpGet = new HttpGet("http://140.238.54.136/api/allTransports");
        httpGet.setHeader("Authorization", getAccessToken());
//        httpGet.addHeader("Content-Type", "application/json");

        CloseableHttpResponse response = client.execute(httpGet);

        HttpEntity responseEntity = response.getEntity();
        String responseString = EntityUtils.toString(responseEntity, StandardCharsets.UTF_8);
        return objectMapper.readValue(responseString, new TypeReference<List<Transport>>() {
        });
    }


    public static UTransport getInfoTranport() throws IOException {
        ObjectMapper objectMapper = new ObjectMapper();

        CloseableHttpClient client = HttpClients.createDefault();

        HttpPost httpGet = new HttpPost("http://140.238.54.136/api/auth/me");
        httpGet.setHeader("Authorization", getAccessToken());

        CloseableHttpResponse response = client.execute(httpGet);

        HttpEntity responseEntity = response.getEntity();
        String responseString = EntityUtils.toString(responseEntity, StandardCharsets.UTF_8);
//        Transport[] transportList = HttpUtil.of(request.getReader()).listModel(Transport[].class);
        JSONObject all = new JSONObject(responseString);
        JSONObject dataObject = all.getJSONObject("data");
        String dataJson = dataObject.toString();
        UTransport transportList = objectMapper.readValue(dataJson, UTransport.class);


        return transportList;
    }


    public static String getNameXa2(Integer parseInt, String xa) {

        try {
            for (Map.Entry<String, String> entry3 : getWardsByDistricID(parseInt).entrySet()) {
                String key3 = entry3.getKey();
                String value3 = entry3.getValue();
                if (key3.equals(xa)) {
                    return value3;
                }
            }
        } catch (IOException e) {
            throw new RuntimeException(e);
        }

        return null;
    }

    public static void main(String[] args) throws IOException {
        System.out.println(
                TranportUntil.getLeadTime(1663, "390103", 1663, "390103", 5, 5, 5, 5)
        );

    }

}
