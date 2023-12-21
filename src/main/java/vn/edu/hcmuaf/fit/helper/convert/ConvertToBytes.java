package vn.edu.hcmuaf.fit.helper.convert;

import java.io.*;
import java.util.Arrays;
import java.util.Base64;

public class ConvertToBytes {

    public static byte[] convertIpToByteArray(InputStream str) throws IOException {
        ByteArrayOutputStream buffer = new ByteArrayOutputStream();
        int nRead;
        byte[] data = new byte[16384];

        while ((nRead = str.read(data, 0, data.length)) != -1) {
            buffer.write(data, 0, nRead);
        }

        buffer.flush();
        byte[] byteArray = buffer.toByteArray();
        return byteArray;
    }

    public static InputStream convertFileToInputStream(String filePath) throws IOException {
        File file = new File(filePath);
        FileInputStream fileInputStream = new FileInputStream(file);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();

        byte[] buffer = new byte[1024];
        int bytesRead;

        try {
            while ((bytesRead = fileInputStream.read(buffer)) != -1) {
                byteArrayOutputStream.write(buffer, 0, bytesRead);
            }

            // Chuyển đổi ByteArrayOutputStream thành ByteArrayInputStream
            return new ByteArrayInputStream(byteArrayOutputStream.toByteArray());
        } finally {
            fileInputStream.close();
            byteArrayOutputStream.close();
        }
    }

    public static String inputStreamToBase64String(InputStream inputStream) throws IOException {
        try {
            byte[] bytes = new byte[1024];
            int bytesRead;
            StringBuilder base64StringBuilder = new StringBuilder();

            while ((bytesRead = inputStream.read(bytes)) != -1) {
                // Encode each chunk of the InputStream to Base64
                byte[] dataToEncode = Arrays.copyOf(bytes, bytesRead);
                String base64Part = Base64.getEncoder().encodeToString(dataToEncode);
                base64StringBuilder.append(base64Part);
            }

            return base64StringBuilder.toString();
        } finally {
            // Close the InputStream using try-with-resources
            if (inputStream != null) {
                inputStream.close();
            }
        }
    }

}
