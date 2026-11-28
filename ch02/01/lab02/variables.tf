variable "env" {
  type    = string
  default = "dev"

  description = "Deploy Environment"
}

variable "port" {
  type    = number
  default = 80
}

variable "public_ip_address" {
  type    = bool
  default = false
}

variable "subnets_cidrs" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

