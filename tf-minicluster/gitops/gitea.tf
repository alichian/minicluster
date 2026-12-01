# here the helm install of gitea is guaranteed 
resource "helm_release" "gitea" {
  name             = "gitea"
  namespace        = "gitea"
  create_namespace = true
  repository       = "https://dl.gitea.com/charts/"
  chart            = "gitea"
  values           = [file("${path.module}/values/gitea.yaml")]

  set_sensitive {
	name = "gitea.admin.password"
	value = random_password.gitea_admin.result
  }
}

output "gitea_admin_password" {
  value     = random_password.gitea_admin.result
  sensitive = true
}

resource "random_password" "gitea_admin" {
  length  = 24
  special = false
}

