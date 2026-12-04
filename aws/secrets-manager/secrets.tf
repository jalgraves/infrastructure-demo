# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

resource "aws_secretsmanager_secret" "this" {
  for_each = {
    for item in flatten([
      for repo_name, repo in local.configs.github_repos : [
        for secret_name, secret in repo.secrets : {
          secret_name             = secret_name
          description             = secret.description
          repo_name               = repo_name
          tags                    = secret.tags
          recovery_window_in_days = try(secret.recovery_window_in_days, 0)
        } if secret.enabled
      ]
    ])
    : "${item.repo_name}:${item.secret_name}" => item
  }
  description             = each.value.description
  name                    = each.value.secret_name
  recovery_window_in_days = each.value.recovery_window_in_days
  tags                    = each.value.tags
}

resource "aws_secretsmanager_secret_version" "default" {
  for_each = {
    for item in flatten([
      for repo_name, repo in local.configs.github_repos : [
        for secret_name, secret in repo.secrets : {
          secret_name    = secret_name
          repo_name      = repo_name
          default_values = secret.default_values
        } if secret.enabled
      ]
    ])
    : "${item.repo_name}:${item.secret_name}" => item
  }

  secret_id     = aws_secretsmanager_secret.this["${each.value.repo_name}:${each.value.secret_name}"].id
  secret_string = jsonencode(each.value.default_values)

  lifecycle {
    ignore_changes = [secret_string]
  }
}
