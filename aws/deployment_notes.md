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

## EC2 Deployment Target

Recommended instance for demo:

Amazon Linux 2023
t2.micro or t3.micro
Docker installed through user data
Port 8080 used for the Flask app
SSH restricted to my IP

## EC2 Deployment Commands

After the image exists in ECR, EC2 will run:

aws ecr get-login-password --region AWS_REGION | docker login --username AWS --password-stdin AWS_ACCOUNT_ID.dkr.ecr.AWS_REGION.amazonaws.com

docker pull AWS_ACCOUNT_ID.dkr.ecr.AWS_REGION.amazonaws.com/student-performance-model:latest

docker stop student-app || true
docker rm student-app || true

docker run -d --name student-app -p 8080:8080 AWS_ACCOUNT_ID.dkr.ecr.AWS_REGION.amazonaws.com/student-performance-model:latest

## Future Deployment Flow

1. Build Docker image
2. Authenticate Docker to ECR
3. Tag Docker image
4. Push image to private ECR repository
5. SSH into EC2
6. Pull latest image
7. Restart container
8. Validate health endpoint
