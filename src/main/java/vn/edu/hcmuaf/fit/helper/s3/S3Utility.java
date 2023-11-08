package vn.edu.hcmuaf.fit.helper.s3;

import software.amazon.awssdk.auth.credentials.EnvironmentVariableCredentialsProvider;
import software.amazon.awssdk.core.ResponseBytes;
import software.amazon.awssdk.core.sync.RequestBody;
import software.amazon.awssdk.regions.Region;
import software.amazon.awssdk.services.s3.S3Client;
import software.amazon.awssdk.services.s3.model.DeleteObjectRequest;
import software.amazon.awssdk.services.s3.model.GetObjectRequest;
import software.amazon.awssdk.services.s3.model.GetObjectResponse;
import software.amazon.awssdk.services.s3.model.PutObjectRequest;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;

public class S3Utility {
    private static final String BUCKET_NAME = "your-bucket-name";
    private static final String REGION = "your-bucket-region";

    private S3Client s3Client;

    public S3Utility() {
        s3Client = S3Client.builder()
                .region(Region.of(REGION))
                .credentialsProvider(EnvironmentVariableCredentialsProvider.create())
                .build();
    }

    public void uploadFile(String fileName, InputStream fileContent) throws IOException {
        s3Client.putObject(PutObjectRequest.builder()
                .bucket(BUCKET_NAME)
                .key(fileName)
                .build(), RequestBody.fromInputStream(fileContent, fileContent.available()));
    }

    public void downloadFile(String fileName, Path destination) throws IOException {
        ResponseBytes<GetObjectResponse> responseBytes = s3Client.getObjectAsBytes(GetObjectRequest.builder()
                .bucket(BUCKET_NAME)
                .key(fileName)
                .build());

        Files.write(destination, responseBytes.asByteArray());
    }

    public void deleteFile(String fileName) {
        s3Client.deleteObject(DeleteObjectRequest.builder()
                .bucket(BUCKET_NAME)
                .key(fileName)
                .build());
    }
}
