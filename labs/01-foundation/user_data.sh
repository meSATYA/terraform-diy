#!/bin/bash
set -euxo pipefail
dnf update -y
dnf install -y httpd
systemctl enable --now httpd
cat >/var/www/html/index.html <<'HTML'
<!doctype html><html><head><title>Terraform class</title></head><body><h1>EC2 created by Terraform</h1><p>Inspect the VPC, subnet, route, security group, IAM profile, S3 bucket, and ECR repository in the plan.</p></body></html>
HTML