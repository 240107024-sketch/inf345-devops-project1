variable "image" {
  description = "The full SHA-tagged OCI image of the INF 345 Notes API"
  type        = string
  default     = "ghcr.io/240107024-sketch/inf345-devops-project1:b61af71d5179e878e590e44f6986df6e1c6d3ba5"
}

variable "internal_port" {
  description = "The port my service listens on inside the container - the contract's PORT"
  type        = number
  default     = 8080
}

variable "host_port" {
  description = "The port on my laptop: http://localhost:<host_port>/healthz"
  type        = number
  default     = 8080
}

variable "restart_policy" {
  description = "What Docker does when my service exits: no, on-failure, always or unless-stopped"
  type        = string
  default     = "no"
}
