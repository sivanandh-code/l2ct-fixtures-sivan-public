resource "task" "slow10" {
  description = "Task 4 - 10 second check"

  config {
    target = resource.container.c1
  }

  condition "c1" {
    description = "check sleeps 10 s then passes"

    check {
      script = "scripts/slow10.sh"
    }
  }
}
