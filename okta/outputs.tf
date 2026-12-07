# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

output "saml_apps" {
  value = {
    for app_name, app in local.configs.saml_apps : app_name => {
      metadata_url = okta_app_saml.this[app_name].metadata_url
      metadata     = okta_app_saml.this[app_name].metadata
    } if app.enabled
  }
}
