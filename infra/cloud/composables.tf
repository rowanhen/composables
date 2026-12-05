# =============================================================================
# composables.tf — Component library showcase
# =============================================================================
#
# Domain:    composables.leitware.com
# Stack:     Vite SPA (React showcase/storybook)
# Hosting:   Cloudflare Pages (direct upload via wrangler)
# Repo:      github.com/rowanhen/composables
# =============================================================================

module "composables_showcase" {
  source = "./modules/pages-project"

  account_id = var.cloudflare_account_id
  zone_id    = data.cloudflare_zone.leitware.zone_id
  name       = "composables-showcase"

  domains = {
    composables = { domain = "composables.leitware.com", dns_name = "composables" }
  }
}
