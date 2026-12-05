variable "account_id" {
  description = "Cloudflare account ID."
  type        = string
}

variable "zone_id" {
  description = "Cloudflare zone ID for DNS records."
  type        = string
}

variable "name" {
  description = "Cloudflare Pages project name (e.g. leitware-marketing)."
  type        = string
}

variable "production_branch" {
  description = "Git branch used for production deployments."
  type        = string
  default     = "main"
}

variable "compatibility_date" {
  description = "Workers compatibility date."
  type        = string
  default     = "2026-04-23"
}

variable "compatibility_flags" {
  description = "Workers compatibility flags."
  type        = list(string)
  default     = ["nodejs_compat"]
}

variable "domains" {
  description = "Map of DNS name to domain config. Key is a label, value has `domain` (full domain) and `dns_name` (record name, e.g. '@', 'www', 'app')."
  type = map(object({
    domain   = string
    dns_name = string
  }))
}
