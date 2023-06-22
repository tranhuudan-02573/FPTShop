package vn.edu.hcmuaf.fit.helper.s3;

import software.amazon.awssdk.auth.credentials.AwsBasicCredentials;
import software.amazon.awssdk.auth.credentials.StaticCredentialsProvider;
import software.amazon.awssdk.core.sync.RequestBody;
import software.amazon.awssdk.regions.Region;
import software.amazon.awssdk.services.s3.S3Client;
import software.amazon.awssdk.services.s3.model.DeleteObjectRequest;
import software.amazon.awssdk.services.s3.model.DeleteObjectResponse;
import software.amazon.awssdk.services.s3.model.PutObjectRequest;
import software.amazon.awssdk.services.s3.model.S3Exception;

import javax.servlet.http.Part;
import java.io.IOException;
import java.io.InputStream;
import java.util.Map;
import java.util.UUID;

public class S3Uploader {
    private static final String BUCKET_NAME = "shopphone";
    private static final String ACCESS_KEY = "AKIAUMZN7TVZMHZDGPFU";
    private static final String SECRET_KEY = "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";

    private static final String DOMAIN = "https://dt9ll72pcjxgj.cloudfront.net";

    private static final S3Client s3Client = S3Client.builder()
            .region(Region.AP_SOUTHEAST_2) // Thay đổi region tương ứng
            .credentialsProvider(StaticCredentialsProvider.create(AwsBasicCredentials.create(ACCESS_KEY, SECRET_KEY)))
            .build();

    public static String uploadFile(Part part, String objectKey, String contentype, Map<String, String> metadata) throws IOException {
        // Tạo tên tệp tin duy nhất từ object key
        String uniqueFileName = generateUniqueFileName(objectKey);


        try (InputStream inputStream = part.getInputStream()) {
            PutObjectRequest putObjectRequest = PutObjectRequest.builder()
                    .bucket(BUCKET_NAME)
                    .key(uniqueFileName)
                    .contentType(contentype)
                    .metadata(metadata)
                    .build();

            s3Client.putObject(putObjectRequest, RequestBody.fromInputStream(inputStream, part.getSize()));
            return DOMAIN + "/" + uniqueFileName;
        } catch (S3Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    public static void deleteObject(String objectKey) {

        DeleteObjectRequest deleteObjectRequest = DeleteObjectRequest.builder()
                .bucket(BUCKET_NAME)
                .key(objectKey)
                .build();

        DeleteObjectResponse deleteObjectResponse = s3Client.deleteObject(deleteObjectRequest);

        System.out.println("Object deleted successfully");
    }


    public static String generateUniqueFileName(String objectKey) {
        String timestamp = String.valueOf(System.currentTimeMillis());
        String uniqueId = UUID.randomUUID().toString();
        String fileName = objectKey.substring(objectKey.lastIndexOf('/') + 1);
        String folderPath = objectKey.substring(0, objectKey.lastIndexOf('/') + 1);

        return folderPath + uniqueId + "_" + timestamp + "_" + fileName;
    }

    public static String getObjectKeyName(String url) {
        String[] strings = url.split("/user/");
        return "user/" + strings[1];
    }

    public static String getObjectKeyName2(String url) {
        String[] strings = url.split("/phone/thumbnail/");
        return "phone/thumbnail/" + strings[1];
    }
    public static String getObjectKeyName3(String url) {
        String[] strings = url.split("/phone/model/");
        return "phone/model/" + strings[1];
    }
    public static String getObjectKeyName4(String url) {
        String[] strings = url.split("/phone/brand/");
        return "phone/brand/" + strings[1];
    }
    public static String getObjectKeyName5(String url) {
        String[] strings = url.split("/phone/sale/");
        return "phone/sale/" + strings[1];
    }
}
