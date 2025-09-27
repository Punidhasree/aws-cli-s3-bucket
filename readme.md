# AWS S3 CLI

A comprehensive guide to creating and managing Amazon S3 buckets using AWS CLI, including object upload, permissions configuration, and public access management.



## 🎯 Overview

This repository contains the complete solution for the AWS S3 , demonstrating how to:
- Create S3 buckets using AWS CLI
- Upload and manage objects
- Configure bucket permissions and public access
- Verify object accessibility through web browsers


## 📋 Prerequisites

- AWS Account with appropriate permissions
- AWS CLI configured
- Basic understanding of AWS S3 concepts
- Access to AWS Management Console
- EC2 instance with CLI access 

## 📁 Repository Structure

```
aws-s3-challenge-lab/
├── README.md
├── docs/
│   └── aws-cli-reference.md
├── scripts/
│   ├── create-bucket.sh
│   ├── upload-object.sh
│   ├── configure-permissions.sh
│   └── cleanup.sh
├── assets/
│   ├── test-files.txt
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
- **Default region name:** `your region`
- **Default output format:** `json`

## 🔧 Challenge Steps

### Step 1: Create S3 Bucket

```bash
aws s3 mb s3://<yourbucketname>
```

**Note:** Replace `<yourbucketname>` with your unique bucket name throughout all commands.

### Step 2: Verify Bucket Creation

### Step 3: Create Test File

### Step 4: Upload Object to Bucket

### Step 5: List Bucket Contents

### Step 6: Generate Object URL

**Test:** Copy the URL to a browser tab - you should receive an access denied error initially.

### Step 7: Configure Public Access

### Step 8: Apply Bucket Policy for Public Read

### Step 9: Verify Policy Application

### Step 10: Test Public Access

1. **Browser Test:** Reload the previously opened URL
2. **CLI Test:** 


Expected result: HTTP 200 OK response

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

To clean up resources after the lab
