locals {
  app_labels = merge(var.common_labels, {
    app = var.app_name
  })
}
