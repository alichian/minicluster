# the terraform specification for my setup
terraform {
  required_providers {
	helm = {
	  source = "hashicorp/helm"
	  version = "~> 2.17"
	}
  }
}

# this is the helm provider specification
provider "helm" {
  kubernetes {
	config_path = "~/.kube/minicluster.yaml"
  }
}




