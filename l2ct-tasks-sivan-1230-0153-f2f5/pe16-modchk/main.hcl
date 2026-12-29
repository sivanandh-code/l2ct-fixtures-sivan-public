resource "lab" "main" {
  title       = "PE16 module check file missing"
  description = "A local module whose task names a check script file that is not in the module"
  layout      = resource.layout.single_column

  content {
    chapter "intro" {
      title = "Intro"
      page "p01" {
        reference = resource.page.p01
      }
    }
  }
}

resource "layout" "single_column" {
  column {
    tab "terminal" {
      target = resource.terminal.shell
    }
  }
}

resource "container" "ubuntu" {
  image {
    name = "ubuntu:24.04"
  }
}

resource "terminal" "shell" {
  target = resource.container.ubuntu
}

resource "page" "p01" {
  title = "Page 1"
  file  = "instructions/p01.md"
  activities = {
    t1 = resource.task.t1
  }
}

resource "task" "t1" {
  description = "Lab task"
  config {
    target = resource.container.ubuntu
  }
  condition "c1" {
    description = "The lab check passes"
    check {
      script          = "scripts/ok.sh"
      failure_message = "Not yet"
    }
  }
}

# The ONE difference from a valid lab: the module's task points at
# scripts/missing_check.sh, which is left out of modules/pe16mod on purpose.
module "pe16mod" {
  source = "./modules/pe16mod"
}
