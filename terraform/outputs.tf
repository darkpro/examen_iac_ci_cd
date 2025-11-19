output "web_public_ip" {
  description = "127.0.0.1" 
  value       = aws_instance.web.public_ip
}
