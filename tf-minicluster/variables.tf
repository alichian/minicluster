resource "random_password" "k3stoken" {
  length  = 32
  special = false
}

resource "random_password" "gitea_admin" {
  length  = 24
  special = false
}
