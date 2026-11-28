terraform {
  required_version = ">= 1.17.0"

  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 6.0"
    }    
  }
}

provider "aws" {
  region = "ap-northeast-2"  
}

# terraform {
#   required_version = ">= 1.17.0"
#   required_providers {
#     azurerm = {
#       source  = "hashicorp/azurerm"
#       version = "~> 4.0" # 4.x 계열 최신 릴리스 허용
#     }
#   }
# }

# provider "azurerm" {
#   subscription_id = "...."
#   features {
#   }
# }
