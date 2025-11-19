variable "aws_region" {
  description = "Región de AWS donde se desplegará la infraestructura"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "Tipo de instancia EC2"
  type        = string
  default     = "t2.micro"
}

variable "project_name" {
  description = "Nombre del proyecto para tags"
  type        = string
  default     = "devops-modulo3"
}

variable "key_name" {
  description = "Nombre del par de claves existente en AWS"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "Rango permitido para SSH"
  type        = string
  default     = "0.0.0.0/0"
}
