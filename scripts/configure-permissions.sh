# Check current public access block settings
aws s3api get-public-access-block --bucket <yourbucketname>

# Remove public access block
aws s3api delete-public-access-block --bucket <yourbucketname>

# Verify removal (should return error - this is expected)
aws s3api get-public-access-block --bucket <yourbucketname>