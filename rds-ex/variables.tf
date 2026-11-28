variable "db_engine" {
  type    = string
  default = "mysql"

  validation {
    condition     = contains(["mysql", "mariadb"], var.db_engine)
    error_message = "db_engine은 mysql, mariadb 중 하나여야 합니다."
  }
}

variable "db_engine_version" {
  type    = string
  default = "8.4"
}

variable "db_instance_class" {
  type    = string
  default = "db.t4g.micro"
}

variable "db_name" {
  type    = string
  default = "petclinic"
}

variable "db_username" {
  type    = string
  default = "petclinic"
}

variable "db_password" {
  type      = string
  sensitive = true

  validation {
    condition     = length(var.db_password) >= 8
    error_message = "db_password는 8자 이상이어야 합니다."
  }
}
