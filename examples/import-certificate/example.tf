provider "aws" {
  region = "ca-central-1"
}

##-----------------------------------------------------------------------------
## acm Module call with import certificate.
##-----------------------------------------------------------------------------
module "acm" {
  source = "./../../"

  name        = "certificate"
  environment = "test"

  import_certificate     = true
  enable_aws_certificate = false
  enable_dns_validation  = false

  private_key       = "${path.module}/clouddrove-private-key.pem"
  certificate_body  = "${path.module}/clouddrove-cert.pem"
  certificate_chain = "${path.module}/clouddrove-chain.crt"
}
