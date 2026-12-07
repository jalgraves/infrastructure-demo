# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

resource "github_repository" "this" {
  for_each = {
    for repo_name, repo in local.configs.repositories : repo_name => repo
  }
  name        = each.key
  description = each.value.description
  visibility  = each.value.visibility

  dynamic "template" {
    for_each = each.value.template != {} ? [1] : []
    content {
      owner                = template.value.owner
      repository           = template.value.repository
      include_all_branches = template.value.include_all_branches
    }
  }
}
