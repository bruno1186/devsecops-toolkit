variable "region" {
  description = "Regiao AWS"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Nome do bucket S3 de artefatos"
  type        = string
}
