resource "apim_apiv4" "marwa_exercice_28" {
  hrid            = "marwa-exercice-28"
  name            = "API-Terraform-Marwa-Exercice-2.8"
  version         = "1.0"
  type            = "PROXY"
  lifecycle_state = "CREATED"
  state           = "STARTED"

  tags = ["marwa-rezgui-homework"]

  listeners = [{
    http = {
      type = "HTTP"
      entrypoints = [{
        type = "http-proxy"
      }]
      paths = [{
        path = "/terraform-marwa-28/"
      }]
    }
  }]

  endpoint_groups = [{
    name = "Default group"
    type = "http-proxy"
    endpoints = [{
      name                  = "httpbin"
      tenants               = ["marwa-dev"]
      type                  = "http-proxy"
      weight                = 1
      inherit_configuration = false
      configuration = jsonencode({
        target = "https://httpbin.org"
      })
      }, {
      name                  = "postman"
      type                  = "http-proxy"
      weight                = 1
      inherit_configuration = false
      tenants               = ["marwa-test"]
      configuration = jsonencode({
        target = "https://postman-echo.com"
      })
    }]
  }]

  plans = [{
    hrid       = "keyless"
    name       = "Keyless"
    type       = "API"
    mode       = "STANDARD"
    validation = "AUTO"
    status     = "PUBLISHED"
    security = {
      type = "KEY_LESS"
    }
  }]
}
