variable "bucket_name" {
  #description = "The name of the S3 bucket"
  type = string
}

variable "bucket_privacy" {
  #description = "The privacy setting for the S3 bucket (e.g., private, public-read)"
  type    = string
  default = null
}