echo "Hello from Amazon S3! This is a test text file for the challenge lab." > test-file.txt
cat test-file.txt

aws s3 cp test-file.txt s3://<yourbucketname>/