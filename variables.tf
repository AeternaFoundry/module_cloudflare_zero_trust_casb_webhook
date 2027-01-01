variable "zero_trust_casb_webhooks" {
  description = <<EOT
Map of zero_trust_casb_webhooks, attributes below
Required:
    - account_id
    - authentication_type
    - destination_url
    - label
Optional:
    - headers
    - signing_secret
    - status
EOT

  type = map(object({
    account_id          = string
    authentication_type = string
    destination_url     = string
    label               = string
    headers = optional(list(object({
      key   = string
      value = optional(string)
    })))
    signing_secret = optional(string)
    status         = optional(string)
  }))
}

