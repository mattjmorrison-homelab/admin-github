resource "github_team" "pi_update_approvers" {
  name        = "pi-update-approvers"
  description = "Required reviewers for pi-provision's dist-upgrade approval gate"
  privacy     = "closed"
}

resource "github_team_membership" "mattjmorrison_pi_update_approvers" {
  team_id  = github_team.pi_update_approvers.id
  username = "mattjmorrison"
  role     = "maintainer"
}

resource "github_repository_environment" "pi_dist_upgrade_approval" {
  repository  = github_repository.repos["pi-provision"].name
  environment = "pi-dist-upgrade-approval"

  reviewers {
    teams = [github_team.pi_update_approvers.id]
  }
}
