terraform {
  required_providers {
    apim = {
      source  = "gravitee-io/apim"
      version = "1.1.0"
    }
  }
}

provider "apim" {
  organization_id = "38907341-741d-42af-9073-41741de2af61"
  environment_id  = "b8135005-7573-4ed5-9350-0575739ed56a"
}
