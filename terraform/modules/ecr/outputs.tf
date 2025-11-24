output "ecr_uri" {
    value = aws_ecr_repository.nginx_repo.repository_url
    description = "ECR private repository URI"
}