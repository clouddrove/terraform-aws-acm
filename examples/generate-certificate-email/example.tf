provider "aws" {
  region = "ca-central-1"
}

##-----------------------------------------------------------------------------
## acm Module call with EMAIL.
##-----------------------------------------------------------------------------
module "acm" {
  source = "./../../"

  name        = "certificate"
  environment = "test"

  enable_dns_validation     = false
  domain_name               = "clouddrove.com"
  subject_alternative_names = ["www.clouddrove.com"]
  validation_method         = "EMAIL"
}
