# AWS Deployment Notes

## ECR Repository

Repository name:

student-performance-model

Repository type:

Private

Image tag:

latest

## Cost Safe Mode

DEPLOY_ENABLED=false

This prevents GitHub Actions from pushing images to ECR or deploying to EC2.

## Future Deployment Flow

1. Build Docker image
2. Authenticate Docker to ECR
3. Tag Docker image
4. Push image to private ECR repository
5. SSH into EC2
6. Pull latest image
7. Restart container
8. Validate health endpoint