resource "lab" "main" {
  title       = "PE16 condition status set by the author"
  description = "A condition that sets the runtime field status"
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
    description = "The check fails until the learner acts"
    # The ONE difference from a valid lab: a runtime field set by the author.
    status = "completed"
    check {
      script          = "scripts/fail.sh"
      failure_message = "Not yet"
    }
  }
}
