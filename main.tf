resource "cloudflare_zero_trust_casb_webhook" "zero_trust_casb_webhooks" {
  for_each = var.zero_trust_casb_webhooks

  account_id          = each.value.account_id
  authentication_type = each.value.authentication_type
  destination_url     = each.value.destination_url
  label               = each.value.label
  headers             = each.value.headers
  signing_secret      = each.value.signing_secret
  status              = each.value.status
}

