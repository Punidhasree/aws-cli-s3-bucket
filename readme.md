# AWS S3 Challenge Lab

A comprehensive guide to creating and managing Amazon S3 buckets using AWS CLI, including object upload, permissions configuration, and public access management.

## 📋 Table of Contents

- [Overview](#overview)
- [Prerequisites](#prerequisites)
- [Lab Objectives](#lab-objectives)
- [Repository Structure](#repository-structure)
- [Setup Instructions](#setup-instructions)
- [Challenge Steps](#challenge-steps)
- [Commands Reference](#commands-reference)
- [Troubleshooting](#troubleshooting)
- [Screenshots](#screenshots)
- [Resources](#resources)

## 🎯 Overview

This repository contains the complete solution for the AWS S3 Challenge Lab, demonstrating how to:
- Create S3 buckets using AWS CLI
- Upload and manage objects
- Configure bucket permissions and public access
- Verify object accessibility through web browsers

**Duration:** Approximately 45 minutes  
**Difficulty:** Beginner to Intermediate

## 📋 Prerequisites

- AWS Account with appropriate permissions
- AWS CLI configured
- Basic understanding of AWS S3 concepts
- Access to AWS Management Console
- EC2 instance with CLI access (provided in lab environment)

## 🎯 Lab Objectives

By completing this lab, you will:

✅ Create an Amazon S3 bucket  
✅ Upload objects to the bucket  
✅ Configure object permissions for public access  
✅ Access objects through a web browser  
✅ List bucket contents using AWS CLI  
✅ Manage public access policies  

## 📁 Repository Structure

```
aws-s3-challenge-lab/
├── README.md
├── docs/
│   ├── lab-instructions.md
│   ├── troubleshooting.md
│   └── aws-cli-reference.md
├── scripts/
│   ├── setup-aws-cli.sh
│   ├── create-bucket.sh
│   ├── upload-object.sh
│   ├── configure-permissions.sh
│   └── cleanup.sh
├── assets/
│   ├── test-files/
│   │   └── test-file.txt
│   └── screenshots/
│       ├── bucket-creation.png
│       ├── object-upload.png
│       ├── public-access.png
│       └── browser-access.png
├── policies/
│   └── bucket-policy.json
└── .gitignore
```

## 🚀 Setup Instructions

### 1. Connect to CLI Host Instance

1. Navigate to EC2 Console
2. Select the `CLI Host` instance
3. Click **Connect** → **EC2 Instance Connect** → **Connect**

### 2. Configure AWS CLI

```bash
aws configure
```

Enter the following when prompted:
- **AWS Access Key ID:** `[Your AccessKey]`
- **AWS Secret Access Key:** `[Your SecretKey]`
- **Default region name:** `us-west-2`
- **Default output format:** `json`

## 🔧 Challenge Steps

### Step 1: Create S3 Bucket

```bash
aws s3 mb s3://bucketgen21
```

**Note:** Replace `bucketgen21` with your unique bucket name throughout all commands.

### Step 2: Verify Bucket Creation

```bash
aws s3 ls
```

### Step 3: Create Test File

```bash
echo "Hello from Amazon S3! This is a test text file for the challenge lab." > test-file.txt
cat test-file.txt
```

### Step 4: Upload Object to Bucket

```bash
aws s3 cp test-file.txt s3://bucketgen21/
```

### Step 5: List Bucket Contents

```bash
# Basic listing
aws s3 ls s3://bucketgen21

# Detailed listing with file sizes
aws s3 ls s3://bucketgen21 --recursive --human-readable --summarize
```

### Step 6: Generate Object URL

```bash
echo "https://bucketgen21.s3.us-west-2.amazonaws.com/test-file.txt"
```

**Test:** Copy the URL to a browser tab - you should receive an access denied error initially.

### Step 7: Configure Public Access

Remove public access block:
```bash
# Check current public access block settings
aws s3api get-public-access-block --bucket bucketgen21

# Remove public access block
aws s3api delete-public-access-block --bucket bucketgen21

# Verify removal (should return error - this is expected)
aws s3api get-public-access-block --bucket bucketgen21
```

### Step 8: Apply Bucket Policy for Public Read

```bash
aws s3api put-bucket-policy \
  --bucket bucketgen21 \
  --policy '{
    "Version": "2012-10-17",
    "Statement": [
      {
        "Sid": "AllowPublicReadMyFile",
        "Effect": "Allow",
        "Principal": "*",
        "Action": "s3:GetObject",
        "Resource": "arn:aws:s3:::bucketgen21/test-file.txt"
      }
    ]
  }'
```

### Step 9: Verify Policy Application

```bash
aws s3api get-bucket-policy --bucket bucketgen21
```

### Step 10: Test Public Access

1. **Browser Test:** Reload the previously opened URL
2. **CLI Test:** 
```bash
curl -I https://bucketgen21.s3.us-west-2.amazonaws.com/test-file.txt
```

Expected result: HTTP 200 OK response

## 📝 Commands Reference

| Action | Command | Description |
|--------|---------|-------------|
| Create Bucket | `aws s3 mb s3://bucket-name` | Creates a new S3 bucket |
| List Buckets | `aws s3 ls` | Lists all buckets in account |
| Upload File | `aws s3 cp file.txt s3://bucket-name/` | Uploads file to bucket |
| List Objects | `aws s3 ls s3://bucket-name` | Lists objects in bucket |
| Get Public Access | `aws s3api get-public-access-block --bucket name` | Shows public access settings |
| Remove Public Block | `aws s3api delete-public-access-block --bucket name` | Removes public access restrictions |
| Apply Policy | `aws s3api put-bucket-policy --bucket name --policy '{...}'` | Applies bucket policy |

## 🔍 Troubleshooting

### Common Issues

**1. Access Denied Error**
- **Problem:** Cannot access object via browser
- **Solution:** Ensure public access block is removed and correct policy is applied

**2. Bucket Name Already Exists**
- **Problem:** S3 bucket names must be globally unique
- **Solution:** Choose a different bucket name

**3. CLI Not Configured**
- **Problem:** AWS CLI returns authentication errors
- **Solution:** Run `aws configure` with correct credentials

**4. Policy Application Failed**
- **Problem:** Bucket policy won't apply
- **Solution:** Ensure public access block is removed first

## 📸 Screenshots

Document your progress with screenshots of:
- [ ] Bucket creation in AWS Console
- [ ] Object upload confirmation
- [ ] Public access configuration
- [ ] Successful browser access
- [ ] CLI command outputs

## 🧹 Cleanup (Optional)

To clean up resources after the lab:

```bash
# Remove objects from bucket
aws s3 rm s3://bucketgen21/test-file.txt

# Delete bucket
aws s3 rb s3://bucketgen21
```

## 📚 Resources

- [AWS S3 Documentation](https://docs.aws.amazon.com/s3/)
- [AWS CLI S3 Commands](https://docs.aws.amazon.com/cli/latest/reference/s3/)
- [S3 Bucket Policies](https://docs.aws.amazon.com/s3/latest/userguide/bucket-policies.html)
- [S3 Public Access Block](https://docs.aws.amazon.com/s3/latest/userguide/access-control-block-public-access.html)

## 🏆 Success Criteria

✅ S3 bucket created successfully  
✅ Object uploaded to bucket  
✅ Object accessible via web browser  
✅ AWS CLI commands executed without errors  
✅ Public access properly configured  
✅ All screenshots captured  

---

**Author:** [Your Name]  
**Date:** [Date]  
**Version:** 1.0  

> **Note:** Remember to replace `bucketgen21` with your chosen unique bucket name throughout all commands and documentation.