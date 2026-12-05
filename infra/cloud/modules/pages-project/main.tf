terraform {
  required_providers {
    cloudflare = {
      source = "cloudflare/cloudflare"
    }
  }
}

resource "cloudflare_pages_project" "this" {
  account_id        = var.account_id
  name              = var.name
  production_branch = var.production_branch

  lifecycle {
    # Some existing Pages projects have Cloudflare/GitHub source metadata or
    # deploy-generated wrangler_config_hash values that the provider reports
    # but our manual-deploy module intentionally does not manage.
    ignore_changes = [
      source,
      deployment_configs["production"].wrangler_config_hash,
      deployment_configs["preview"],
    ]
  }

  deployment_configs = {
    production = {
      compatibility_date  = var.compatibility_date
      compatibility_flags = var.compatibility_flags
    }

    preview = {
      compatibility_date  = var.compatibility_date
      compatibility_flags = var.compatibility_flags
    }
  }
}

resource "cloudflare_pages_domain" "this" {
  for_each = var.domains

  account_id   = var.account_id
  project_name = cloudflare_pages_project.this.name
  name         = each.value.domain
}

resource "cloudflare_dns_record" "this" {
  for_each = var.domains

  zone_id = var.zone_id
  name    = each.value.dns_name
  content = "${cloudflare_pages_project.this.name}.pages.dev"
  type    = "CNAME"
  proxied = true
  ttl     = 1
}
