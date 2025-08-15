variable "bucket_name" {
  description = "douglus-test-cicd"
  type        = string
}

variable "tags" {
  description = "Tags"
  type        = map(string)
  default     = {}
}
