terraform {
  backend "s3" {
    bucket       = "simple-monitoring-tfstate-719484290566-af-south-1"
    key          = "simple-monitoring/terraform.tfstate"
    region       = "af-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
