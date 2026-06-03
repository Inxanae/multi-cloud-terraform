output "eks_record" {
  value = aws_route53_record.eks.fqdn
}

output "gke_record" {
  value = aws_route53_record.gke.fqdn
}
