resource "container" "modbox" {
  image {
    name = "ubuntu:24.04"
  }
}

resource "task" "modtask" {
  description = "Module task"
  config {
    target = resource.container.modbox
  }
  condition "c1" {
    description = "The module check passes"
    check {
      # left out of the module on purpose: this missing file is what the case tests
      script          = "scripts/missing_check.sh"
      failure_message = "Not yet"
    }
  }
}
