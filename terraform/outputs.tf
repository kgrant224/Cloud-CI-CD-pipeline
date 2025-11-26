output "blue_web_ip" {
  description = "Public IP of the Blue Web server"
  value       = aws_instance.blue_web.public_ip
}

output "green_web_ip" {
  description = "Public IP of the Green Web server"
  value       = aws_instance.green_web.public_ip
}
