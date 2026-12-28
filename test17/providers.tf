terraform {
  backend "local" {
    path = "/Users/wim/Documents/terraform-state/test17/terraform.tfstate"
  }

  required_providers {
    authentik = {
      source  = "goauthentik/authentik"
      version = "2026.11.0"
    }
  }
}

provider "authentik" {
  url   = "https://authentik.tail858f03.ts.net"
}
