package vn.edu.hcmuaf.fit.helper.s3;

import com.amazonaws.AmazonServiceException;
import com.amazonaws.auth.AWSCredentials;
import com.amazonaws.auth.AWSStaticCredentialsProvider;
import com.amazonaws.auth.BasicAWSCredentials;
import com.amazonaws.regions.Regions;
import com.amazonaws.services.s3.AmazonS3;
import com.amazonaws.services.s3.AmazonS3ClientBuilder;
import com.amazonaws.services.s3.model.Bucket;
import com.amazonaws.services.s3.model.DeleteObjectsRequest;
import com.amazonaws.services.s3.model.ObjectListing;
import com.amazonaws.services.s3.model.S3ObjectSummary;

import java.io.File;
import java.util.List;

public class Upload {
    public static void main(String[] args) {
        AWSCredentials credentials = new BasicAWSCredentials(
                "AKIAUMZN7TVZMHZDGPFU",
                "VcnLsF0Br0DYLRZzosCTosmO0bMfLtc4jFjCleSZ"
        );
        AmazonS3 s3client = AmazonS3ClientBuilder
                .standard()
                .withCredentials(new AWSStaticCredentialsProvider(credentials))
                .withRegion(Regions.US_EAST_1)
                .build();

        String bucketName = "huudan-bucket";

        if (s3client.doesBucketExist(bucketName)) {
            System.out.println("name exits");
            return;
        }

        s3client.createBucket(bucketName);

        List<Bucket> buckets = s3client.listBuckets();
        for (Bucket bucket : buckets) {
            System.out.println(bucket.getName());
        }

        try {
            s3client.deleteBucket("baeldung-bucket-test2");
        } catch (AmazonServiceException e) {
            System.err.println(e.getErrorMessage());
            return;
        }

        s3client.putObject(
                bucketName,
                "Document/hello.txt",
                new File("/Users/user/Document/hello.txt")
        );

        ObjectListing objectListing = s3client.listObjects(bucketName);
        for (S3ObjectSummary os : objectListing.getObjectSummaries()) {
            System.out.println(os.getKey());
        }


        String objkeyArr[] = {
                "document/hello.txt",
                "document/pic.png"
        };

        DeleteObjectsRequest delObjReq = new DeleteObjectsRequest("baeldung-bucket")
                .withKeys(objkeyArr);
        s3client.deleteObjects(delObjReq);
//        List<Bucket> buckets = s3client.listBuckets();
//        for (Bucket bucket : buckets) {
//            System.out.println(bucket.getName());
//        }
//
//        System.out.println(s3client);
    }
}
