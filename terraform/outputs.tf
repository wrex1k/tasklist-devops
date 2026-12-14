output "instance_id" {
  description = "EC2 instance identifier."
  value       = aws_instance.tasklist.id
}

output "public_ip" {
  description = "Public IPv4 address of the EC2 instance."
  value       = aws_instance.tasklist.public_ip
}

output "frontend_url" {
  description = "TaskList frontend URL, restricted by the Security Group to client_cidr."
  value       = "http://${aws_instance.tasklist.public_ip}:30080"
}

output "ssh_command" {
  description = "SSH command for the EC2 instance."
  value       = "ssh -i .ssh/tasklist-ec2 ec2-user@${aws_instance.tasklist.public_ip}"
}
