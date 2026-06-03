resource "aws_route53_record" "eks" {
  zone_id = var.zone_id
  name    = "eks.${var.environment}.example.com"
  type    = "CNAME"
  ttl     = 60
  records = [var.cluster_dns]
}

resource "aws_route53_record" "gke" {
  zone_id = var.zone_id
  name    = "gke.${var.environment}.example.com"
  type    = "CNAME"
  ttl     = 60
  records = [var.gke_dns_name]
}
