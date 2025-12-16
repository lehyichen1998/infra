resource "auth0_action" "action" {
  name    = var.action_name
  runtime = var.runtime
  deploy  = true
  code    = var.code

  supported_triggers {
    id      = "post-login"
    version = "v3"
  }
}

resource "auth0_trigger_actions" "flow" {
  trigger = "post-login"

  actions {
    id           = auth0_action.action.id
    display_name = auth0_action.action.name
  }
}
