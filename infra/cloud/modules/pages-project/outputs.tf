output "project_name" {
  description = "Cloudflare Pages project name."
  value       = cloudflare_pages_project.this.name
}

output "pages_url" {
  description = "The *.pages.dev URL."
  value       = "https://${cloudflare_pages_project.this.subdomain}"
}

output "domains" {
  description = "Custom domains bound to this project."
  value       = { for k, v in cloudflare_pages_domain.this : k => v.name }
}
