# Intentionally minimal – logic split into multiple files for clarity.
# This file can be used later for locals, common tags, etc.

locals {
  common_tags = {
    Project = var.project_name
    Managed = "terraform"
  }
}
