resource "authentik_user" "test_admin" {
  username  = "test-admin"
  name      = "Administrator"
  email     = "wim.vandenwyngaert+admin@gmail.com"
  is_active = true
  type      = "internal"
  attributes = jsonencode({
    settings = {
      locale = ""
    }
  })
}

resource "authentik_user" "test_viewer" {
  username  = "test-viewer"
  name      = "Viewer"
  email     = "wim.vandenwyngaert+viewer@gmail.com"
  is_active = true
  type      = "internal"
  attributes = jsonencode({
    settings = {
      locale = ""
    }
  })
}

resource "authentik_user" "test_no_permissions" {
  username  = "test-no-permissions"
  name      = "No Permissions"
  email     = "wim.vandenwyngaert+no-permissions@gmail.com"
  is_active = true
  type      = "internal"
  attributes = jsonencode({
    settings = {
      locale = ""
    }
  })
}

resource "authentik_group" "testcli_admin" {
  name = "testcli-admin"
  users = [
    authentik_user.test_admin.id,
  ]
}

resource "authentik_group" "testcli_list_databases" {
  name = "testcli-list-databases"
  users = [
    authentik_user.test_viewer.id,
  ]
}

resource "authentik_group" "testcli_list_users" {
  name = "testcli-list-users"
  users = [
    authentik_user.test_viewer.id,
  ]
}

resource "authentik_group" "testcli_list_vms" {
  name = "testcli-list-vms"
  users = [
    authentik_user.test_viewer.id,
  ]
}
