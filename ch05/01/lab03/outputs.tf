output "module" {
  value = {
    workload = module.workload
    iam      = module.iam
    network  = module.network
  }
}