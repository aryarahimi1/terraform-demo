terraform {
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

provider "github" {
  token = var.token  # This pulls from the variable above
}

resource "github_repository" "my_new_repo" {
  name        = "new1"
  visibility  = "public"
}
