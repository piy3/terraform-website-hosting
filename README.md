# Static Website Hosting with Terraform

A Terraform project that deploys a static website to AWS using S3 and CloudFront CDN with Origin Access Control (OAC) for secure content delivery.

## Architecture

<img src="public\architecture.png"></img>

- **S3 Bucket**: Stores static website files (HTML, CSS, JS)
- **CloudFront Distribution**: Global CDN for fast content delivery
- **Origin Access Control (OAC)**: Ensures S3 bucket is only accessible through CloudFront
- **Remote State**: State stored in S3 backend for collaboration

## Prerequisites

- AWS CLI configured with credentials
- Terraform installed (v1.0+)
- An existing S3 bucket for Terraform state (`terraform-state-2024`)

## Usage

1. **Configure variables**:
   Edit `terraform.tfvars` with your bucket name

2. **Initialize Terraform**:
   ```bash
   terraform init
   ```

3. **Deploy infrastructure**:
   ```bash
   terraform apply
   ```

4. **Access your website**:
   After deployment, the CloudFront distribution URL will be output. Visit it to see your website.

5. **Update website content**:
   - Modify files in the `www/` directory
   - Run `terraform apply` to upload changes
   - Invalidate CloudFront cache if needed:
     ```bash
     aws cloudfront create-invalidation --distribution-id <DISTRIBUTION_ID> --paths "/*"
     ```

## Resources Created

- S3 bucket with public access blocked
- CloudFront distribution with HTTPS redirect
- Origin Access Control for secure S3 access
- S3 bucket policy allowing CloudFront access
- S3 objects for each file in `www/` directory

## File Structure

```
├── backend.tf          # Remote state configuration
├── main.tf             # Main infrastructure resources
├── variables.tf        # Variable definitions
├── terraform.tfvars    # Variable values
├── outputs.tf          # Output definitions
└── www/                # Website files
    ├── index.html
    ├── style.css
    └── index.js
```

## Clean Up

To destroy all resources:
```bash
terraform destroy
```
