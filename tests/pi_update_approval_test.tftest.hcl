mock_provider "github" {}

override_resource {
  target = github_team.pi_update_approvers
  values = {
    id = "900001"
  }
}

run "pi_update_approval_resources_are_configured" {
  command = plan

  variables {
    github_owner = "mattjmorrison-homelab"
  }

  assert {
    condition     = github_team.pi_update_approvers.name == "pi-update-approvers"
    error_message = "github_team.pi_update_approvers must be named \"pi-update-approvers\""
  }

  assert {
    condition     = github_repository_environment.pi_dist_upgrade_approval.environment == "pi-dist-upgrade-approval"
    error_message = "github_repository_environment.pi_dist_upgrade_approval must be named \"pi-dist-upgrade-approval\""
  }
}
